From: "GeoffreyFrogeye" <GeoffreyFrogeye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfait: init at 1.2.1
Date: Tue, 10 Nov 2026 19:55:08 +0000
Message-ID: <481455.rc4529789795@nixpkgs.nixlore.dev>
In-Reply-To: <481455.rc4517696268@nixpkgs.nixlore.dev>
References: <481455@nixpkgs.nixlore.dev> <481455.rc4517696268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481455#discussion_r4529789795
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  meta = {
> +    description = "CalDAV task manager for power users";
> +    homepage = "https://codeberg.org/trougnouf/cfait";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ geoffreyfrogeye ];
> +    mainProgram = "cfait";
> +    platforms = lib.platforms.all;

It's even less than that. I think maybe it's better to just use the default from `buildRustPackage`? I did that instead.
