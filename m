From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emscripten: 4.0.21 -> 4.0.22
Date: Sat, 27 Dec 2025 07:55:11 +0000
Message-ID: <474383.c3693811756@nixpkgs.nixlore.dev>
In-Reply-To: <474383@nixpkgs.nixlore.dev>
References: <474383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474383#issuecomment-3693811756
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still broken:
```
emscripten> Stdout:
emscripten> /nix/store/9n5arngwndf7xrdxsjfjiv9w2k7w8q1j-emscripten-4.0.22/bin/emcc: /nix/store/9n5arngwndf7xrdxsjfjiv9w2k7w8q1j-emscripten-4.0.22/share/emscripten/emcc.py: /usr/bin/env: bad interpreter: No such file or directory
emscripten>
emscripten> None
emscripten>
emscripten> ----------------------------------------------------------------------
emscripten> Ran 1 test in 0.019s
emscripten>
emscripten> FAILED (failures=1)
```
