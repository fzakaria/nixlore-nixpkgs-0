From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.9.0 -> 1.9.1
Date: Fri, 26 Sep 2025 18:28:52 +0000
Message-ID: <445307.c3339957018@nixpkgs.nixlore.dev>
In-Reply-To: <445307@nixpkgs.nixlore.dev>
References: <445307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445307#issuecomment-3339957018
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we need https://github.com/mesonbuild/meson/commit/8b3c6c9fb4b27c1a5635d2b498275ed2eb326a8f for the LLVM 21 bump, otherwise `strictDeps` gets weird. Haven’t had time to test this yet, sorry.
