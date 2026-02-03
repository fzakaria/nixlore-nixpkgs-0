From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codex: 0.92.0 -> 0.111.0
Date: Tue, 03 Feb 2026 21:52:16 +0000
Message-ID: <486323.rc2761156888@nixpkgs.nixlore.dev>
In-Reply-To: <486323.r3747788611@nixpkgs.nixlore.dev>
References: <486323@nixpkgs.nixlore.dev> <486323.r3747788611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486323#discussion_r2761156888
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py

This change should go into a separate PR because this is causing all rust packages to rebuild. See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging
