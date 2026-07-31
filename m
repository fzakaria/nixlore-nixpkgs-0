From: "daneov" <daneov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Fri, 31 Jul 2026 09:17:40 +0000
Message-ID: <547493.rc3689375145@nixpkgs.nixlore.dev>
In-Reply-To: <547493.rc3687207262@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev> <547493.rc3687207262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#discussion_r3689375145
X-GitHub-Login: daneov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kenjutu-kjn/package.nix b/pkgs/by-name/ke/kenjutu-kjn/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  # Included because tests write to the $HOME directory
> +  # and afterwards read the files back to verify the result
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';
> +
> +  postInstall = ''

Could you elaborate, or point to an example? `for` remind me of a `for` loop, but I don't think that's what you're referring to.
