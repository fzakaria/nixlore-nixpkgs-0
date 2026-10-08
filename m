From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photosuite: init at 0.9.15
Date: Thu, 08 Oct 2026 11:38:48 +0000
Message-ID: <568968.rc4218428619@nixpkgs.nixlore.dev>
In-Reply-To: <568968.patch.59e709c0eac5@nixpkgs.nixlore.dev>
References: <568968@nixpkgs.nixlore.dev> <568968.patch.59e709c0eac5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568968#discussion_r4218428619
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photosuite/package.nix b/pkgs/by-name/ph/photosuite/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    fetchSubmodules = true;
> +    hash = "sha256-O9VHpiAfgkamABBmKC7vEf/uO990+Q2zSgXQRe1MhW0=";
> +  };
> +
> +  cargoRoot = "src-tauri";
> +  buildAndTestSubdir = "src-tauri";
> +  cargoHash = "sha256-q9QRmI3pSP+MB9tGih05376IE3/X55PMzrJ0nwJIh60=";
> +  __structuredAttrs = true;

Hi. Could you move `__structuredAttrs` right after `pname` and `version` please?
