From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] treewide: prepare Rust packages for structuredAttrs by putting OPENSSL_NO_VENDOR in env
Date: Tue, 30 Dec 2025 22:20:08 +0000
Message-ID: <472529.c3700677617@nixpkgs.nixlore.dev>
In-Reply-To: <472529@nixpkgs.nixlore.dev>
References: <472529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472529#issuecomment-3700677617
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's zero rebuilds. Putting env variables into `env` is a no-op if `__structuredAttrs` is not enabled.
