From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-nextest
Date: Mon, 27 Oct 2025 16:54:09 +0000
Message-ID: <456113.c3452354823@nixpkgs.nixlore.dev>
In-Reply-To: <456113@nixpkgs.nixlore.dev>
References: <456113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456113#issuecomment-3452354823
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the changes from the last version https://github.com/nextest-rs/nextest/compare/cargo-nextest-0.9.107...cargo-nextest-0.9.108 add in [`usdt`](https://github.com/oxidecomputer/usdt/) but disable it for x86-64 darwin

that repo has an issue about not working on macOS, but i'm not sure if it's architecture specific: https://github.com/oxidecomputer/usdt/issues/331
