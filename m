From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] generateShellCompletions: init hook
Date: Fri, 23 Oct 2026 20:45:09 +0000
Message-ID: <576489.rc4364077590@nixpkgs.nixlore.dev>
In-Reply-To: <576489.patch.ad4845ec4d7e@nixpkgs.nixlore.dev>
References: <576489@nixpkgs.nixlore.dev> <576489.patch.ad4845ec4d7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576489#discussion_r4364077590
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/generateShellCompletions.section.md b/doc/hooks/generateShellCompletions.section.md
> @@ -0,0 +1,86 @@
> [...]
> +
> +### `generateShellCompletions` {#generateshellcompletions-function}
> +
> +```
> +generateShellCompletions [--program <path>] [--cmd <name>] [--shells <list>] [--env <name>=<value>]... [--] [<arg>...]
> +```
> +
> +Runs the program once for each shell, and installs what it prints on standard output as the completion script of that shell.

```suggestion
This hook runs the specified program once for each shell, and installs what it prints on standard output as the completion script for that shell.
```
