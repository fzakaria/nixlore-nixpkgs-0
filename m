From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasmtime: add enableShared/enableStatic & shell completions
Date: Sat, 06 Sep 2025 11:06:27 +0000
Message-ID: <440501.c3261871986@nixpkgs.nixlore.dev>
In-Reply-To: <440501@nixpkgs.nixlore.dev>
References: <440501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440501#issuecomment-3261871986
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this is already possible by just building the `dev` output

Right now we're still always *building* both things, but most users will download just what they need from the binary cache.
