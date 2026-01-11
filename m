From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commit-notifier: init at 0-unstable-2026-01-10
Date: Sun, 11 Jan 2026 09:12:24 +0000
Message-ID: <478284.rc2679368887@nixpkgs.nixlore.dev>
In-Reply-To: <478284.patch.98c7e0fe25ad@nixpkgs.nixlore.dev>
References: <478284@nixpkgs.nixlore.dev> <478284.patch.98c7e0fe25ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478284#discussion_r2679368887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commit-notifier/package.nix b/pkgs/by-name/co/commit-notifier/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  buildInputs = [
> +    sqlite
> +    libgit2
> +    openssl
> +  ];
> +
> +  meta = {
> +    description = "A simple telegram bot monitoring commit status.";

```suggestion
    description = "Simple telegram bot monitoring commit status";
```
