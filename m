From: "sudosubin" <sudosubin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor-cli: init at 0-unstable-2025-08-22
Date: Tue, 12 Aug 2025 01:42:36 +0000
Message-ID: <432035.rc2268374786@nixpkgs.nixlore.dev>
In-Reply-To: <432035.rc2265159469@nixpkgs.nixlore.dev>
References: <432035@nixpkgs.nixlore.dev> <432035.rc2265159469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432035#discussion_r2268374786
X-GitHub-Login: sudosubin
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

Thanks for the feedback. I added the missing `sourceProvenance` in a recent commit. :)
