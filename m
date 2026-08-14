From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moreutils: enable structuredAttrs, use finalAttrs
Date: Fri, 14 Aug 2026 20:18:10 +0000
Message-ID: <552679.rc3786903356@nixpkgs.nixlore.dev>
In-Reply-To: <552679.patch.38e170b7e1c6@nixpkgs.nixlore.dev>
References: <552679@nixpkgs.nixlore.dev> <552679.patch.38e170b7e1c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552679#discussion_r3786903356
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/moreutils/default.nix b/pkgs/tools/misc/moreutils/default.nix

```suggestion
    "CC=${lib.getExe stdenv.cc}"
```
or something like that?
