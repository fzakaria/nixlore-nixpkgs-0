From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] john: rolling-2404 -> rolling-2604
Date: Wed, 20 May 2026 10:42:20 +0000
Message-ID: <515122.c4497521211@nixpkgs.nixlore.dev>
In-Reply-To: <515122@nixpkgs.nixlore.dev>
References: <515122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515122#issuecomment-4497521211
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash doesn't match (anymore?)
```
$ nix build -f. john
error: hash mismatch in fixed-output derivation '/nix/store/bc40abxakf6qx189fs94yk4w5haag3xj-source.drv':
         specified: sha256-Fzt9KnMFBTdPpQMSlXe/zG9LMylAZnC6uzU4yJ6HSUk=
            got:    sha256-zO1/KUJe3LvYCGlwVpNg5uDwPRD0ql/7anErb7tywC0=
```
