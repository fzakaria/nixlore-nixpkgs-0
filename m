From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 5.6.0 -> 5.6.1
Date: Mon, 05 Oct 2026 12:30:55 +0000
Message-ID: <558358.c5994486026@nixpkgs.nixlore.dev>
In-Reply-To: <558358@nixpkgs.nixlore.dev>
References: <558358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558358#issuecomment-5994486026
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, this is quite weird: Apparently Darktable is somehow stuck in version check phase on `aarch64-darwin`. So most likely something is causing Darktable to hang during startup when the builder tries to run `darktable --version`.
