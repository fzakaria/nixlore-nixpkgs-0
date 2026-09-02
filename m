From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/93] home-assistant: 2026.8.3 -> 2026.9.0
Date: Wed, 02 Sep 2026 23:04:31 +0000
Message-ID: <559280.rc3919475597@nixpkgs.nixlore.dev>
In-Reply-To: <559280.patch.c27025ddd884@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev> <559280.patch.c27025ddd884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280#discussion_r3919475597
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -372,6 +373,7 @@ python3Packages.buildPythonApplication rec {
>      cronsim
>      cryptography
>      fnv-hash-fast
> +    gazetteer-matcher

This should not be part of the commit that adds gazetteer-matcher.
