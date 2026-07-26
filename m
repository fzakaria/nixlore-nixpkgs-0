From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt.withConfig: prevent an empty path segment in PATH when `config.runtimeInputs` is empty
Date: Sun, 26 Jul 2026 16:16:40 +0000
Message-ID: <545570.c5084314234@nixpkgs.nixlore.dev>
In-Reply-To: <545570@nixpkgs.nixlore.dev>
References: <545570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545570#issuecomment-5084314234
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense for `makeWrapper` (and `makeBinaryWrapper`)'s `--prefix` and `--suffix` to skip empty segments, or is there a valid use case?

It seems a bit onerous to have to check this in every usage of `makeWrapper`, especially if it is a security issue.
