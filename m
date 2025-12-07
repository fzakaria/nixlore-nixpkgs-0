From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amazon-ion: include c_ext module
Date: Sun, 07 Dec 2025 21:41:12 +0000
Message-ID: <461391.c3623484036@nixpkgs.nixlore.dev>
In-Reply-To: <461391@nixpkgs.nixlore.dev>
References: <461391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461391#issuecomment-3623484036
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess `leaveDotGit` is not a good idea after all.
```
error: hash mismatch in fixed-output derivation '/nix/store/i46iialzwajmaqdxr0sa1fr6krq3ck22-source.drv':
         specified: sha256-wM4EybnRcIO4iblhxC3lPZuhG4CCUi04hSN4PIZyCnY=
            got:    sha256-QL8NxEcC2Z9pi+tCdm7hEBsj0C/ykMT5R1PgefUguxA=
```
