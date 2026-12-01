From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: use replaceVars instead of substitute
Date: Tue, 01 Dec 2026 01:49:16 +0000
Message-ID: <595872.c7297931788@nixpkgs.nixlore.dev>
In-Reply-To: <595872@nixpkgs.nixlore.dev>
References: <595872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595872#issuecomment-7297931788
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`replaceVars` can substitute `@out@`?!

Edit: Ah! No. It’s the `setupHooks` implementation in the stdenv’s `setup.sh` that uses `substituteAllStream`, which will replace `@out@` with `$out`.
