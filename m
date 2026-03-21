From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wpewebkit,webkitgtk_{6_0,4_1}: refactor to unified common.nix; add webkit WPE Port
Date: Sat, 21 Mar 2026 06:59:59 +0000
Message-ID: <501400.rc2969245641@nixpkgs.nixlore.dev>
In-Reply-To: <501400.r3984003482@nixpkgs.nixlore.dev>
References: <501400@nixpkgs.nixlore.dev> <501400.r3984003482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501400#discussion_r2969245641
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpewebkit/package.nix b/pkgs/by-name/wp/wpewebkit/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +      An Open Source Web engine for Linux-based embedded devices designed with flexibility and hardware acceleration in mind,
> +      leveraging common 3D graphics APIs for best performance.
> +    '';
> +
> +    homepage = "https://wpewebkit.org";
> +    license = with lib.licenses; [
> +      bsd2
> +    ];

See https://webkit.org/licensing-webkit/
