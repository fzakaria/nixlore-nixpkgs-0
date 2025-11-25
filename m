From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasm-bindgen-cli_0_2_104: init at 0.2.104
Date: Tue, 25 Nov 2025 16:56:44 +0000
Message-ID: <443183.c3576622978@nixpkgs.nixlore.dev>
In-Reply-To: <443183@nixpkgs.nixlore.dev>
References: <443183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443183#issuecomment-3576622978
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping a project to `wasm-bindgen[-cli]` 0.2.104 showed this error for me:

> "failed to find the `__wbindgen_externref_table_dealloc` function"

I don't have enough context into rust wasm world, but being able to simply use the `_0_2_100` variant of this package got me unblocked on that front, so a +1 on keeping some versions in nixpkgs :smile:
