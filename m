From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-nextest
Date: Tue, 28 Oct 2025 15:13:31 +0000
Message-ID: <456113.c3457003240@nixpkgs.nixlore.dev>
In-Reply-To: <456113@nixpkgs.nixlore.dev>
References: <456113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456113#issuecomment-3457003240
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`usdt` [calls `dtrace` at build time](https://github.com/oxidecomputer/usdt/blob/9a58fa8a730daabda2633382cb96eaa4f9d9a531/usdt-impl/src/linker.rs#L318-L326), but `dtrace` is not currently packaged in `pkgs.darwin`.

cc'ing the darwin core maintainers for input: @emilazy @reckenrode
