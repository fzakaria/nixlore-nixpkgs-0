From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-next-26.05] yarn-berry: patch `got` dependency
Date: Mon, 14 Sep 2026 14:00:14 +0000
Message-ID: <563221.c5665180447@nixpkgs.nixlore.dev>
In-Reply-To: <563221@nixpkgs.nixlore.dev>
References: <563221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563221#issuecomment-5665180447
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the patchPhase of `electron.unwrapped` for me.  Hydra log: https://hydra.nixos.org/build/345581983/step/1/log/tail
