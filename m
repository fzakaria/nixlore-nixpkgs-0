From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zls_0_17: init at 0.17.0; zig, zls: default to 0.17
Date: Mon, 19 Oct 2026 21:46:28 +0000
Message-ID: <575750.rc4319201624@nixpkgs.nixlore.dev>
In-Reply-To: <575750.rc4317183732@nixpkgs.nixlore.dev>
References: <575750@nixpkgs.nixlore.dev> <575750.rc4317183732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575750#discussion_r4319201624
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6707,18 +6707,19 @@ with pkgs;
>      ;
>  
>    # If this is updated, the default zls version should also be updated to match the default zig version.
> -  zig = zig_0_16;
> +  zig = zig_0_17;

One PR is fine, I recall this being typical of how Zig has been updated. In general, it's recommended to use the versioned attribute if you care about breakage. The breakage errors are quite obvious that it's a Zig update since there's typically language breaking changes which break the builds.
