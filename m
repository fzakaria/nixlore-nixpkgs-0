From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbutler: 0.14.19 -> 0.15.10
Date: Mon, 11 Aug 2025 16:18:32 +0000
Message-ID: <431873.c3175710864@nixpkgs.nixlore.dev>
In-Reply-To: <431873@nixpkgs.nixlore.dev>
References: <431873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431873#issuecomment-3175710864
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhh, that patch file is very hard to look at. I'm guessing it patches `Cargo.toml` and then replaces half of `Cargo.lock`, but in this case I'd rather see `cp ${./Cargo.lock} Cargo.lock` in `postPatch` or something, since then the patch file can be around 10 lines, which is much more reasonable.
