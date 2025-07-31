From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-cargo-vendor-util: tolerate existing dirs
Date: Thu, 31 Jul 2025 06:39:40 +0000
Message-ID: <429681.c3138735984@nixpkgs.nixlore.dev>
In-Reply-To: <429681@nixpkgs.nixlore.dev>
References: <429681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429681#issuecomment-3138735984
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I won't say itll get merged quickly (it has been waiting for a while), but it at least *could* get merged.

Until then, try to fix the upsteam Cargo.toml (and therefore Cargo.lock) file so that you don't have a duplication issue.

(Note: this duplication thing can't even be handled by the official cargo tooling itself: `cargo vendor` also fails)
