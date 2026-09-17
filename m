From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stinkpot: init at 0.1.0
Date: Thu, 17 Sep 2026 14:57:02 +0000
Message-ID: <551548.rc4038293333@nixpkgs.nixlore.dev>
In-Reply-To: <551548.rc3770769425@nixpkgs.nixlore.dev>
References: <551548@nixpkgs.nixlore.dev> <551548.rc3770769425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551548#discussion_r4038293333
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stinkpot/package.nix b/pkgs/by-name/st/stinkpot/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = {
> +    description = "sqlite-backed shell history";
> +    mainProgram = "stinkpot";
> +    homepage = "https://tangled.org/oppi.li/stinkpot";
> +    maintainers = [ lib.maintainers.supermarin ];
> +    platforms = lib.platforms.unix;
> +  };

Sorry I never responded to this one, looks like I started a review instead of submitting a comment. I pinged the author on tangled and they added the license.
