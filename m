From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] home-assistant: 2026.10.4 -> 2026.11.1
Date: Tue, 10 Nov 2026 20:10:18 +0000
Message-ID: <583840.rc4529946637@nixpkgs.nixlore.dev>
In-Reply-To: <583840.patch.1b90b8425144@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev> <583840.patch.1b90b8425144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840#discussion_r4529946637
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meteo-lt-pkg/default.nix b/pkgs/development/python-modules/meteo-lt-pkg/default.nix
> @@ -20,6 +20,13 @@ buildPythonPackage rec {
>      hash = "sha256-BOLmU4Hj/vL8HUrRJ0mC2s/rPOXI5kqPQPsL7a8rip8=";
>    };
>  
> +  postPatch = ''
> +    # tests do not free time properly

```suggestion
    # tests do not freeze time properly
```
