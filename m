From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: 3.4.4 -> 3.5.0
Date: Mon, 24 Aug 2026 07:22:28 +0000
Message-ID: <552582.c5391976041@nixpkgs.nixlore.dev>
In-Reply-To: <552582@nixpkgs.nixlore.dev>
References: <552582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552582#issuecomment-5391976041
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, some tests fail on darwin (repeatedly); see around the `FAIL` lines in
https://hydra.nixos.org/build/343034394/step/3/log

This would block the `nixpkgs-unstable` channel later.
