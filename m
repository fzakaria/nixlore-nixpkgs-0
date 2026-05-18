From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tauon: 9.1.3 -> 10.0.1
Date: Mon, 18 May 2026 21:27:15 +0000
Message-ID: <521640.rc3262277506@nixpkgs.nixlore.dev>
In-Reply-To: <521640.rc3262187914@nixpkgs.nixlore.dev>
References: <521640@nixpkgs.nixlore.dev> <521640.rc3262187914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521640#discussion_r3262277506
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix

The question is mainly which one the tauon pyproject.toml refers to? If it points to pypresence then keeping lynxpresence here in the derivation doesn't really do anything. If it does refer to pypresence then waiting for #438068 sounds like a good idea.
