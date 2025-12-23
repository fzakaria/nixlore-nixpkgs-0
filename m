From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: use setupHook attribute on zig derivation
Date: Tue, 23 Dec 2025 16:22:34 +0000
Message-ID: <473413.rc2643701818@nixpkgs.nixlore.dev>
In-Reply-To: <473413.patch.1dfa28594068@nixpkgs.nixlore.dev>
References: <473413@nixpkgs.nixlore.dev> <473413.patch.1dfa28594068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473413#discussion_r2643701818
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/redirects.json b/doc/redirects.json
> @@ -2731,11 +2731,14 @@
> [...]
>    ],
> -  "zig-hook-variables-honored": [
> -    "index.html#zig-hook-variables-honored"
> +  "zig-similar-variables": [
> +    "index.html#zig-similar-variables"
> +  ],
> +  "zig-variables-honored": [
> +    "index.html#zig-variables-honored"

```json
  "dont-set-zig-default-flags": [
    "index.html#dont-set-zig-default-flags",
    "index.html#zig-hook-similar-variables"
  ],
  "zig-similar-variables": [
    "index.html#zig-similar-variables",
  ],
  "zig-variables-honored": [
    "index.html#zig-variables-honored",
    "index.html#zig-hook-variables-honored"
  ],
```
