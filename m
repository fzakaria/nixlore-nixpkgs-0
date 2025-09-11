From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jiratui: init at 1.1.0
Date: Thu, 11 Sep 2025 12:53:25 +0000
Message-ID: <442025.rc2340714203@nixpkgs.nixlore.dev>
In-Reply-To: <442025.patch.5c877f727e1e@nixpkgs.nixlore.dev>
References: <442025@nixpkgs.nixlore.dev> <442025.patch.5c877f727e1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442025#discussion_r2340714203
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jiratui/package.nix b/pkgs/by-name/ji/jiratui/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  pythonRelaxDeps = [
> +    # click>=8.2.1 not satisfied by version 8.1.8
> +    "click"
> +  ];
> +
> +  meta = {
> +    description = "A Textual User Interface for interacting with Atlassian Jira from your shell";

```suggestion
    description = "Textual User Interface for interacting with Atlassian Jira from your shell";
```
