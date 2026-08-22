From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchsvn, fetchsvnssh: enable strictDeps, enable structuredAttrs
Date: Sat, 22 Aug 2026 10:18:01 +0000
Message-ID: <552753.c5379729714@nixpkgs.nixlore.dev>
In-Reply-To: <552753@nixpkgs.nixlore.dev>
References: <552753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552753#issuecomment-5379729714
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchsvn` has been tested by invalidating the hash, building `nix-build -A netpbm.src` - got the same hash back.

`fetchsvnssh` and `fetchsvnrevision` are unused in `nixpkgs` - I can either leave this in based on visual inspection of the code, or I can drop the relevant commits.
