From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-25.05 iteration 2 - 2025-07-29
Date: Sun, 03 Aug 2025 07:26:44 +0000
Message-ID: <429274.c3148004893@nixpkgs.nixlore.dev>
In-Reply-To: <429274@nixpkgs.nixlore.dev>
References: <429274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429274#issuecomment-3148004893
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] `gnat*` on aarch64-linux regressed build:
  https://hydra.nixos.org/eval/1817272?filter=gnat&compare=trunk#tabs-now-fail
  So far I don't get why.  I'd expect that the patch-level gcc14 update might've caused this, but we have it on nixpkgs master, and the issue is not there, and I failed to find any change that looks like addressing this.
