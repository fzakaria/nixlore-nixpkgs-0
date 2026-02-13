From: "aos" <aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.llm-anthropic: 0.20 -> 0.23, adopt
Date: Fri, 13 Feb 2026 16:15:27 +0000
Message-ID: <487509.rc2804989126@nixpkgs.nixlore.dev>
In-Reply-To: <487509.patch.1b5f7dd8e039@nixpkgs.nixlore.dev>
References: <487509@nixpkgs.nixlore.dev> <487509.patch.1b5f7dd8e039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487509#discussion_r2804989126
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-anthropic/default.nix b/pkgs/development/python-modules/llm-anthropic/default.nix
> @@ -1,8 +1,10 @@
>  {
>    lib,
> +  stdenv,

```suggestion
```
Doesn't look like it's being used anywhere
