From: "74k1" <74k1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waytator: 1.2.4 -> 1.2.5
Date: Tue, 13 Oct 2026 06:34:50 +0000
Message-ID: <573496.rc4255456581@nixpkgs.nixlore.dev>
In-Reply-To: <573496.patch.f3580436e039@nixpkgs.nixlore.dev>
References: <573496@nixpkgs.nixlore.dev> <573496.patch.f3580436e039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573496#discussion_r4255456581
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waytator/package.nix b/pkgs/by-name/wa/waytator/package.nix

According to the release-notes, version 1.2.5 added a required runtime dependency of `wl-clipboard`:

> `wl-clipboard` is now a required runtime dependency.

https://github.com/faetalize/waytator/releases/tag/v1.2.5

Therefore we might want to add wl-clipboard here.
