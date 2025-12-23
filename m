From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: use setupHook attribute on zig derivation
Date: Tue, 23 Dec 2025 16:20:46 +0000
Message-ID: <473413.rc2643697797@nixpkgs.nixlore.dev>
In-Reply-To: <473413.patch.1dfa28594068@nixpkgs.nixlore.dev>
References: <473413@nixpkgs.nixlore.dev> <473413.patch.1dfa28594068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473413#discussion_r2643697797
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/redirects.json b/doc/redirects.json
> @@ -2710,17 +2710,17 @@
> [...]
> -    "index.html#zig-hook-variables-controlling"
> +  "zig-variables-controlling": [
> +    "index.html#zig-variables-controlling"
>    ],
> -  "zig-hook-exclusive-variables": [
> -    "index.html#zig-hook-exclusive-variables"
> +  "zig-exclusive-variables": [
> +    "index.html#zig-exclusive-variables"

You should retain the redirects from the old anchors to the new ones. I've typed out what this file should look like for you:
```json
  "zig": [
    "index.html#zig",
    "index.html#zig-hook"
  ],
  "zig-example-code-snippet": [
    "index.html#zig-example-code-snippet",
    "index.html#zig-hook-example-code-snippet"
  ],
  "zig-variables-controlling": [
    "index.html#zig-variables-controlling",
    "index.html#zig-hook-variables-controlling"
  ],
  "zig-exclusive-variables": [
    "index.html#zig-exclusive-variables",
    "index.html#zig-hook-exclusive-variables"
  ],
```
