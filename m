From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.perl: pass in prefixed ranlib
Date: Mon, 28 Sep 2026 17:17:57 +0000
Message-ID: <497424.c5874996083@nixpkgs.nixlore.dev>
In-Reply-To: <497424@nixpkgs.nixlore.dev>
References: <497424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497424#issuecomment-5874996083
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for the holdup, could you tell me why you need this? :)

`pkgsStatic.perl` currently builds on my `x86-64_linux` but not `aarch64-darwin` where it fails with the error from the commit message
