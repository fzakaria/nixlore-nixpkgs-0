From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-09-05
Date: Fri, 11 Sep 2026 08:40:42 +0000
Message-ID: <560469.c5631779188@nixpkgs.nixlore.dev>
In-Reply-To: <560469@nixpkgs.nixlore.dev>
References: <560469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560469#issuecomment-5631779188
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] `lean` itself also and almost all leanPackages
  https://hydra.nixos.org/build/344538361/step/4/log/tail
  Maintainers: @thoughtpolice
- [ ] `lomiri.*` has lots of issues
  https://hydra.nixos.org/eval/1829052?filter=lomiri&compare=1829047#tabs-now-fail
  Some might be simple like 58c7c90d692088, some show some cmake stuff (we now had cmake: 4.3.4 -> 4.4.2).
  Maintainers: @OPNA2608
