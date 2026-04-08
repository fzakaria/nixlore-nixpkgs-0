From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.7.11 -> 2.8.4
Date: Wed, 08 Apr 2026 03:32:00 +0000
Message-ID: <503933.rc3049027101@nixpkgs.nixlore.dev>
In-Reply-To: <503933.patch.67ccbd4dc70a@nixpkgs.nixlore.dev>
References: <503933@nixpkgs.nixlore.dev> <503933.patch.67ccbd4dc70a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503933#discussion_r3049027101
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/music-assistant-models/default.nix b/pkgs/development/python-modules/music-assistant-models/default.nix
> @@ -54,14 +55,14 @@ buildPythonPackage rec {
> [...]
>  
>    passthru.tests = {
> -    inherit music-assistant-client;
> +    inherit music-assistant music-assistant-client;
>    };
>  
>    meta = {
>      description = "Models used by Music Assistant (shared by client and server";

```suggestion
    description = "Models used by Music Assistant (shared by client and server)";
```

Nit
