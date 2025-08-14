From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: 2.03.33 -> 2.03.34
Date: Thu, 14 Aug 2025 05:45:49 +0000
Message-ID: <431260.c3187038923@nixpkgs.nixlore.dev>
In-Reply-To: <431260@nixpkgs.nixlore.dev>
References: <431260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431260#issuecomment-3187038923
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something changed in `staging` since and now it disallows `bash` refs:

```
$ nix build --no-link github:NixOS/nixpkgs/pull/431260/merge#lvm2
error: output '/nix/store/hd5ma1y2wypyixdwvp4agra06nvh7nq7-lvm2-2.03.34' is not allowed to refer to the following paths:
         /nix/store/mqfx2l9zyqrmjbyizzdrj4ynqxfpxdif-bash-interactive-5.3p3
```
