From: "martinpitt" <martinpitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: umockdev when building in QEMU
Date: Sun, 08 Nov 2026 19:25:03 +0000
Message-ID: <570197.c6726002440@nixpkgs.nixlore.dev>
In-Reply-To: <570197@nixpkgs.nixlore.dev>
References: <570197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570197#issuecomment-6726002440
X-GitHub-Login: martinpitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I'm afraid not -- the regular CI builds pass, like [latest NixOS run](https://github.com/martinpitt/umockdev/actions/runs/42211839243/job/127872108865). But there's no useful information here (logs, reproducer, etc.). But then again I don't know another place which builds packages in emulation -- Debian/Ubuntu/Fedora/GitHub actions all have native builders.
