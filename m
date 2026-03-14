From: "Milkshiift" <Milkshiift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goofcord: 1.7.1 -> 2.2.0
Date: Sat, 14 Mar 2026 18:33:56 +0000
Message-ID: <487177.c4061052844@nixpkgs.nixlore.dev>
In-Reply-To: <487177@nixpkgs.nixlore.dev>
References: <487177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487177#issuecomment-4061052844
X-GitHub-Login: Milkshiift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GoofCord switched from venmic in favor of a custom implementation, [patchcord](https://github.com/Milkshiift/patchcord), which should be much easier to build.
Prebuilt binaries use nightly Rust to achieve a smaller file size, but stable Rust will always be supported.
The path to the built binary can be specified with `GOOFCORD_PATCHCORD_PATH`.
