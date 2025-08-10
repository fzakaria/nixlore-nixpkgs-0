From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor-cli: init at 0-unstable-2025-08-22
Date: Sun, 10 Aug 2025 07:42:51 +0000
Message-ID: <432035.rc2265159469@nixpkgs.nixlore.dev>
In-Reply-To: <432035.patch.4cd81eaad5bd@nixpkgs.nixlore.dev>
References: <432035@nixpkgs.nixlore.dev> <432035.patch.4cd81eaad5bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432035#discussion_r2265159469
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cursor-cli/package.nix b/pkgs/by-name/cu/cursor-cli/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  meta = {
> +    description = "Cursor CLI";
> +    homepage = "https://cursor.com/cli";
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ sudosubin ];
> +    platforms = builtins.attrNames sources;
> +    mainProgram = "cursor-agent";
> +  };

This needs a binary `sourceProvenance`, since we're not building from source.
