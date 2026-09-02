From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/93] home-assistant: 2026.8.3 -> 2026.9.0
Date: Wed, 02 Sep 2026 23:06:22 +0000
Message-ID: <559280.rc3919485203@nixpkgs.nixlore.dev>
In-Reply-To: <559280.rc3919475597@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev> <559280.rc3919475597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280#discussion_r3919485203
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -372,6 +373,7 @@ python3Packages.buildPythonApplication rec {
>      cronsim
>      cryptography
>      fnv-hash-fast
> +    gazetteer-matcher

I pushed some fixups that solve that.
