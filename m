From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasmtime: add enableShared/enableStatic & shell completions
Date: Sat, 06 Sep 2025 07:07:47 +0000
Message-ID: <440501.c3261454746@nixpkgs.nixlore.dev>
In-Reply-To: <440501@nixpkgs.nixlore.dev>
References: <440501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440501#issuecomment-3261454746
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since we are optimizing, I'm wondering if it would make sense to add an option to skip wasmtime-cli, if a project only needs the C API.

@nekowinston oops, nvm, this is already possible by just building the `dev` output.
