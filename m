From: "thbemme" <thbemme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: update mbedtls version
Date: Thu, 23 Oct 2025 16:46:07 +0000
Message-ID: <450824.c3438050513@nixpkgs.nixlore.dev>
In-Reply-To: <450824@nixpkgs.nixlore.dev>
References: <450824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450824#issuecomment-3438050513
X-GitHub-Login: thbemme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will this be back ported to 25.05? Lutris is failing with insecure package warning on 25.05:

```shell
error: Package ‘mbedtls-2.28.10’ in /nix/store/58hq018zklzi0jyjfks7g4q02bckvp7j-source/pkgs/development/libraries/mbedtls/generic.nix:68 is marked as insecure, refusing to evaluate.
```
