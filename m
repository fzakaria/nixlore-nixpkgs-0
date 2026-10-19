From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: run pre/post hooks automatically
Date: Mon, 19 Oct 2026 13:12:05 +0000
Message-ID: <570194.c6268041798@nixpkgs.nixlore.dev>
In-Reply-To: <570194@nixpkgs.nixlore.dev>
References: <570194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570194#issuecomment-6268041798
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may also be a good idea to print a deprecation warning when `runHook` is used explicitly inside the phases, like `--replace` does in `substituteInPlace`.
