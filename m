From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.15.14 -> 0.15.18
Date: Tue, 28 Oct 2025 06:54:39 +0000
Message-ID: <456364.c3454894661@nixpkgs.nixlore.dev>
In-Reply-To: <456364@nixpkgs.nixlore.dev>
References: <456364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456364#issuecomment-3454894661
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

arm64 checksum was wrong for me:

```
error: build of '/nix/store/myisb0m590idjr56clzzhr5hg9q02939-opencode-node_modules-0.15.18.drv' on 'ssh-ng://nix@jamie' failed: hash mismatch in fixed-output derivation '/nix/store/myisb0m590idjr56clzzhr5hg9q02939-opencode-node_modules-0.15.18.drv':
         specified: sha256-8pJBLNPuF7+wcUCNoI9z68q5Pl6Mvm1ZvIDianLPdHo=
            got:    sha256-zQfbh4X/FtoVh2A7YEEZKmCHnot6lsCzxwTJwkEdu10=
error: Cannot build '/nix/store/myisb0m590idjr56clzzhr5hg9q02939-opencode-node_modules-0.15.18.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/mgmfcy4dfpvalhb4cah38anjcjjzflx0-opencode-node_modules-0.15.18
```
