From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcs3: 0.0.37 -> 0.0.38, unvendor some dependencies
Date: Sun, 05 Oct 2025 10:07:14 +0000
Message-ID: <448077.c3368917829@nixpkgs.nixlore.dev>
In-Reply-To: <448077@nixpkgs.nixlore.dev>
References: <448077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448077#issuecomment-3368917829
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched back to the vendored AsmJIT, this should fix the `aarch64-linux` build.
