From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] termtekst: migrate to pyproject; use tag, hash and --replace-fail
Date: Wed, 10 Jun 2026 16:54:48 +0000
Message-ID: <530386.rc3390040256@nixpkgs.nixlore.dev>
In-Reply-To: <530386.patch.b7a6c8c76782@nixpkgs.nixlore.dev>
References: <530386@nixpkgs.nixlore.dev> <530386.patch.b7a6c8c76782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530386#discussion_r3390040256
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termtekst/package.nix b/pkgs/by-name/te/termtekst/package.nix

```suggestion
   substituteInPlace setup.py \
     --replace-fail "assert" "assert 1==1 #"
   substituteInPlace src/tt \
     --replace-fail "locale.setlocale" "#locale.setlocale"
```
