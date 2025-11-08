From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata-tray: init at 0.7.1
Date: Sat, 08 Nov 2025 12:02:39 +0000
Message-ID: <458994.rc2506876125@nixpkgs.nixlore.dev>
In-Reply-To: <458994.patch.708ffb66ab85@nixpkgs.nixlore.dev>
References: <458994@nixpkgs.nixlore.dev> <458994.patch.708ffb66ab85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458994#discussion_r2506876125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanata-tray/package.nix b/pkgs/by-name/ka/kanata-tray/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    sha256 = "sha256-IR8mWt8pLBZ24+6xY8OBFRYAYLwcRKfbGTAE0bOcLuk=";
> +  };
> +
> +  vendorHash = "sha256-tW8NszrttoohW4jExWxI1sNxRqR8PaDztplIYiDoOP8=";
> +
> +  env = {
> +    CGO_ENABLED = 1;
> +    GO111MODULE = "on";

We don't need this deprecated variable
