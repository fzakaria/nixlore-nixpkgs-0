From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.llm-anthropic: 0.20 -> 0.23, adopt
Date: Fri, 13 Feb 2026 18:55:23 +0000
Message-ID: <487509.rc2805628044@nixpkgs.nixlore.dev>
In-Reply-To: <487509.rc2804989126@nixpkgs.nixlore.dev>
References: <487509@nixpkgs.nixlore.dev> <487509.rc2804989126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487509#discussion_r2805628044
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-anthropic/default.nix b/pkgs/development/python-modules/llm-anthropic/default.nix
> @@ -1,8 +1,10 @@
>  {
>    lib,
> +  stdenv,

That always gets me once I've removed a platform conditional. Thanks for spotting it. (Done)
