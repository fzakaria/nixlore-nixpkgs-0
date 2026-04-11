From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gts: fix Darwin build by setting -std=gnu17.
Date: Sat, 11 Apr 2026 07:11:03 +0000
Message-ID: <508619.c4228411278@nixpkgs.nixlore.dev>
In-Reply-To: <508619@nixpkgs.nixlore.dev>
References: <508619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508619#issuecomment-4228411278
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, [on *-linux this builds](https://hydra.nixos.org/eval/1824331?filter=gts.&compare=unstable#tabs-still-succeed).  I'm not sure why the C23 stuff in this staging-next iteration breaks darwin only.  Maybe the defaults really do differ, or e.g. clang might behave a bit different from gcc in this respect.
