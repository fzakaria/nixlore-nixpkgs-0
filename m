From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-25.11 iteration 2 - 2025-12-27
Date: Fri, 02 Jan 2026 09:20:10 +0000
Message-ID: <475079.c3704829596@nixpkgs.nixlore.dev>
In-Reply-To: <475079@nixpkgs.nixlore.dev>
References: <475079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475079#issuecomment-3704829596
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `man` fails on aarch64-darwin
  Hydra has retried a few times: https://hydra.nixos.org/build/317425367#tabs-buildsteps
  and I fail to reproduce the issue locally
  
  Test skipped at least since 1551a606a70, so I'm checking it off though it's not really fixed properly.
