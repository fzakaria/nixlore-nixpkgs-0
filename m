From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lxde: drop scope and migrate to by-name
Date: Tue, 02 Sep 2025 21:36:47 +0000
Message-ID: <438741.rc2317227972@nixpkgs.nixlore.dev>
In-Reply-To: <438741.patch.e85dba0ea924@nixpkgs.nixlore.dev>
References: <438741@nixpkgs.nixlore.dev> <438741.patch.e85dba0ea924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438741#discussion_r2317227972
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -110,6 +110,8 @@
>  
>  - [private-gpt](https://github.com/zylon-ai/private-gpt) service has been removed by lack of maintenance upstream.
>  
> +- `lxde` scope has been remove and lxde has been moved to `pkgs/by-name`.

These are notes for users, not maintainers. `by-name` is an implementation detail.
```suggestion
- `lxde` scope has been removed, and its packages have been moved the top-level
```
