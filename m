From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: rename fetchzip -> fetchArchive
Date: Mon, 25 Oct 2021 09:10:29 +0000
Message-ID: <142204.c950700375@nixpkgs.nixlore.dev>
In-Reply-To: <142204@nixpkgs.nixlore.dev>
References: <142204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142204#issuecomment-950700375
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit message lacks motivation.

> there actually is a nixpkgs alternative for builtins.fetchTarball

They are quite different. `fetchTarball` does not result in a fixed-output derivation, just a store path, and runs at evaluation time.
