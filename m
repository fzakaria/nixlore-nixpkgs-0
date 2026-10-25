From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rom: init at 0.3.1
Date: Sun, 25 Oct 2026 15:56:11 +0000
Message-ID: <578391.rc4371426684@nixpkgs.nixlore.dev>
In-Reply-To: <578391.rc4368131392@nixpkgs.nixlore.dev>
References: <578391@nixpkgs.nixlore.dev> <578391.rc4368131392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578391#discussion_r4371426684
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rom/package.nix b/pkgs/by-name/ro/rom/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-92cikSkMicuSv8eK7J6J8BEnjnxKNQmKtVCS5OPGyhM=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A flamboyant output monitor for the Nix build tool";

Fixed
