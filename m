From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] nixos/systemd: patch to avoid update-utmp failure with audit 4.2
Date: Fri, 31 Jul 2026 10:52:51 +0000
Message-ID: <547195.c5142087959@nixpkgs.nixlore.dev>
In-Reply-To: <547195@nixpkgs.nixlore.dev>
References: <547195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547195#issuecomment-5142087959
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow this commit/merge broke `nixosTests.predictable-interface-names.predictableSystemdStage1` and a couple others.  You can see those on Hydra:
https://hydra.nixos.org/eval/1827667#tabs-still-fail
