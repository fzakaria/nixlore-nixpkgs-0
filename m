From: "Eviepayne" <Eviepayne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisparr 2.0.0.1282 -> 3.0.1.1319
Date: Wed, 29 Oct 2025 14:18:16 +0000
Message-ID: <456648.c3461806100@nixpkgs.nixlore.dev>
In-Reply-To: <456648@nixpkgs.nixlore.dev>
References: <456648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456648#issuecomment-3461806100
X-GitHub-Login: Eviepayne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: hash mismatch in fixed-output derivation '/nix/store/lhrv9q3sj2n5f1k38187yrbpllycr7ah-whisparr-x64-linux-3.0.1.1319.tar.gz.drv':
         specified: sha256-xPDtIeb5I6Pyc0D1b3WIF9L5oTuuT9cHdgiKC2Gmd5k=
            got:    sha256-zLyO+r2U2t62YIxTncDQJSoxz5zmGIDtuy+LnVKbPMk=
```
I encountered this a few times while trying to build this.
The source server sometimes pre-maturely closes the download resulting in that zLyO hash
