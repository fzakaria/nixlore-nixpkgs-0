From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix without AWS support
Date: Sat, 09 May 2026 03:10:01 +0000
Message-ID: <494268.c4411239474@nixpkgs.nixlore.dev>
In-Reply-To: <494268@nixpkgs.nixlore.dev>
References: <494268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494268#issuecomment-4411239474
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone else lands here, `withAWS` is now a parameter to `libstore` not `nix-store`.
