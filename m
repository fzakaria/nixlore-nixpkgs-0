From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages: migrate to by-name
Date: Thu, 09 Oct 2025 09:31:40 +0000
Message-ID: <449896.c3384987141@nixpkgs.nixlore.dev>
In-Reply-To: <449896@nixpkgs.nixlore.dev>
References: <449896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449896#issuecomment-3384987141
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should an entry in `.git-blame-ignore-revs` be added for the migration commit?

Btw `tqdm` is need to be installed to run the python script:
```py
#! /usr/bin/env nix-shell
#! nix-shell -i python3 -p "python3.withPackages (ps: [ ps.tqdm ])"
```
