From: "ein-shved" <ein-shved@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitwatch: add message option
Date: Mon, 13 Oct 2025 14:36:51 +0000
Message-ID: <451681.rc2426541261@nixpkgs.nixlore.dev>
In-Reply-To: <451681.patch.024fd0a28ca7@nixpkgs.nixlore.dev>
References: <451681@nixpkgs.nixlore.dev> <451681.patch.024fd0a28ca7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451681#discussion_r2426541261
X-GitHub-Login: ein-shved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/gitwatch.nix b/nixos/modules/services/monitoring/gitwatch.nix
> @@ -84,6 +86,11 @@ in
>              type = nullOr str;
>              default = null;
>            };
> +          message = lib.mkOption {
> +            description = "Optional message to use in as commit message.";

```suggestion
            description = "Optional text to use in as commit message; All occurrences of `%d` will be replaced by formatted date/time";
```
