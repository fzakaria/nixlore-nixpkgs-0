From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deno
Date: Sun, 05 Apr 2026 08:28:18 +0000
Message-ID: <506707.c4188528340@nixpkgs.nixlore.dev>
In-Reply-To: <506707@nixpkgs.nixlore.dev>
References: <506707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506707#issuecomment-4188528340
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aarch64-darwin` Hydra failure is a disk space issue, but `aarch64-linux` is a real regression, fix is here: https://github.com/NixOS/nixpkgs/pull/506893
