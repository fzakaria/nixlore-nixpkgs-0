From: "aki05162525" <aki05162525@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2026.10.3 -> 2026.10.17
Date: Fri, 23 Oct 2026 14:18:00 +0000
Message-ID: <577218.c6367020392@nixpkgs.nixlore.dev>
In-Reply-To: <577218@nixpkgs.nixlore.dev>
References: <577218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577218#issuecomment-6367020392
X-GitHub-Login: aki05162525
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin failure was `lists_every_process_on_macos` calling `ps`, which isn't on PATH in the build env. Added `darwin.ps` to nativeCheckInputs, builds fine locally now.

@konradmalik mind re-running nixpkgs-review?
