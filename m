From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] empire-compiler: 0.4.3 -> 2.0.0
Date: Tue, 14 Jul 2026 08:39:01 +0000
Message-ID: <539461.c4967019459@nixpkgs.nixlore.dev>
In-Reply-To: <539461@nixpkgs.nixlore.dev>
References: <539461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539461#issuecomment-4967019459
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: hash mismatch in fixed-output derivation '/nix/store/6n534r4zlkjc9mkzi464d1bc7ydjibn1-source.drv':
         specified: sha256-mjB7I9nMNjiypUoGL0lS3u7Ygn1J7QBc//GqA4IRJrM=
            got:    sha256-/Oapb/Q4rRPxG/5PX8y8gpKCMmGtzBqlT7ar/4D/IFo=
```

when changing the src, remember to update the hash, otherwise you use the old one in the store ;)
