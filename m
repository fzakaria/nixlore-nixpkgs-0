From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: Improve Cargo.lock mismatch error message
Date: Fri, 26 Jun 2026 06:46:21 +0000
Message-ID: <531979.c4807037702@nixpkgs.nixlore.dev>
In-Reply-To: <531979@nixpkgs.nixlore.dev>
References: <531979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531979#issuecomment-4807037702
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Hm, it looks like this requires updating `cargoHash` on every rust package. I would say that hydra team should run this build and update all hashes?~~
nvm, `cargoHash` is not affected
