From: "OldUser101" <OldUser101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] impactor: init at 2.6.0
Date: Sat, 08 Aug 2026 15:16:51 +0000
Message-ID: <547597.rc3740942342@nixpkgs.nixlore.dev>
In-Reply-To: <547597.patch.9738548d822f@nixpkgs.nixlore.dev>
References: <547597@nixpkgs.nixlore.dev> <547597.patch.9738548d822f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547597#discussion_r3740942342
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/impactor/package.nix b/pkgs/by-name/im/impactor/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  meta = with lib; {
> +    description = "Feature rich iOS/tvOS sideloading application written in Rust.";
> +    homepage = "https://github.com/claration/Impactor";
> +    license = with licenses; [
> +      mit
> +      bsd3
> +    ];
> +    # maintainers = [ idkdontaskm3 ];

Maintainers line is commented out, is this intentional?
