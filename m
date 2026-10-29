From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.posthog: 7.71.0 -> 7.91.1
Date: Thu, 29 Oct 2026 20:30:28 +0000
Message-ID: <578265.c6507620841@nixpkgs.nixlore.dev>
In-Reply-To: <578265@nixpkgs.nixlore.dev>
References: <578265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578265#issuecomment-6507620841
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `aarch64-darwin` (sandbox = relaxed)
> ❌ 25 packages failed to build:

FYI, all but `seagoat` and `vectorcode`/`vectorcode-nvim` build with `--option sandbox false`. I haven't yet looked what it would take to make these work with `relaxed` (ZHF-type work takes precedence).
