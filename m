From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-02-08
Date: Thu, 19 Feb 2026 12:46:34 +0000
Message-ID: <488406.c3927066836@nixpkgs.nixlore.dev>
In-Reply-To: <488406@nixpkgs.nixlore.dev>
References: <488406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488406#issuecomment-3927066836
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It wants `lipo`, some xcode developer tool conditionally on aarch64-darwin. I tried passing `darwin.binutils-unwrapped`, but that didn't change anything.

Maybe using [this lipo](https://github.com/konoui/lipo) which is provided in Nixpkgs in `lipo-go` package.
