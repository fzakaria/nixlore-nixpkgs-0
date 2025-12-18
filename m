From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlit-tui: init at 1.0.1
Date: Thu, 18 Dec 2025 22:16:13 +0000
Message-ID: <472154.rc2632818666@nixpkgs.nixlore.dev>
In-Reply-To: <472154.patch.c6b1a63a10c2@nixpkgs.nixlore.dev>
References: <472154@nixpkgs.nixlore.dev> <472154.patch.c6b1a63a10c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472154#discussion_r2632818666
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlit-tui/package.nix b/pkgs/by-name/sq/sqlit-tui/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  disabledTests = [
> +    "test_installer_cancel_terminates_process" # timeout error
> +  ];
> +
> +  meta = {
> +    description = "The lazygit of SQL databases - a lightweight TUI for SQL Server, PostgreSQL, MySQL, SQLite, and more";
> +    homepage = "https://github.com/Maxteabag/sqlit";

```suggestion
    homepage = "https://github.com/Maxteabag/sqlit";
    changelog = "https://github.com/Maxteabag/sqlit/releases/tag/${src.tag}";
```
