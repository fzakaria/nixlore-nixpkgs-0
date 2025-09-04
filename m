From: "mcjocobe" <mcjocobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zuban: init at 0.0.21
Date: Thu, 04 Sep 2025 19:31:20 +0000
Message-ID: <440133.rc2323276817@nixpkgs.nixlore.dev>
In-Reply-To: <440133.rc2323128040@nixpkgs.nixlore.dev>
References: <440133@nixpkgs.nixlore.dev> <440133.rc2323128040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440133#discussion_r2323276817
X-GitHub-Login: mcjocobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zu/zuban/package.nix b/pkgs/by-name/zu/zuban/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Mypy-compatible Python Language Server built in Rust";
> +    homepage = "zubanls.com";

Thanks on it
