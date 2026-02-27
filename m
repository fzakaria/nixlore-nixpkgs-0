From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passt: 2025_09_19.623dbf6 -> 2026_01_20.386b5f5
Date: Fri, 27 Feb 2026 09:45:10 +0000
Message-ID: <492083.c3971872033@nixpkgs.nixlore.dev>
In-Reply-To: <492083@nixpkgs.nixlore.dev>
References: <492083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492083#issuecomment-3971872033
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This merge blocks the `nixos-unstable` channel through causing `nixosTests.podman` to hang and time out.  Log e.g. https://hydra.nixos.org/build/322995147/nixlog/96/tail

I reproduce the issue locally, bisected and retested the merge commit and its parent.  /cc @NixOS/podman
