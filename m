From: "amerocu" <amerocu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cypress: 15.19.0 -> 16.2.1
Date: Sun, 08 Nov 2026 16:20:42 +0000
Message-ID: <562252.rc4506897628@nixpkgs.nixlore.dev>
In-Reply-To: <562252.patch.974108f2bff9@nixpkgs.nixlore.dev>
References: <562252@nixpkgs.nixlore.dev> <562252.patch.974108f2bff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562252#discussion_r4506897628
X-GitHub-Login: amerocu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cypress/package.nix b/pkgs/by-name/cy/cypress/package.nix
> @@ -127,8 +128,5 @@ stdenv.mkDerivation rec {
>        Crafter
>        jonhermansen
>      ];
> -    knownVulnerabilities = [
> -      "Uses Electron 37.6.0, EOL on October 4, 2025, Several CVEs known."
> -    ];
>    };
> -}

Cypress 16.2.1 uses Electron 41.7.0 which is EOL. I would suggest adding this:
```
    knownVulnerabilities = [
      "Uses Electron 41.7.0, EOL on August 24, 2026."
    ];
```

https://releases.electronjs.org/schedule
