From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.05] pixi-pack: 0.6.2 -> 0.7.4
Date: Sat, 25 Oct 2025 18:05:22 +0000
Message-ID: <455591.c3446988229@nixpkgs.nixlore.dev>
In-Reply-To: <455591@nixpkgs.nixlore.dev>
References: <455591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455591#issuecomment-3446988229
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the dependencies require Rust 1.88+, backporting is off the table I guess. What we can do instead is patch the dependencies to use astral-tokio-tar 0.5.6 instead of tokio-tar 0.3.1.
