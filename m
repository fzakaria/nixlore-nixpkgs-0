From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasmtime: add enableShared/enableStatic & shell completions
Date: Sat, 06 Sep 2025 06:56:59 +0000
Message-ID: <440501.r3191649587@nixpkgs.nixlore.dev>
In-Reply-To: <440501@nixpkgs.nixlore.dev>
References: <440501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440501#pullrequestreview-3191649587
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @nekowinston!

Since we are optimizing, I'm wondering if it would make sense to add an option to skip `wasmtime-cli`, if a project only needs the C API.
