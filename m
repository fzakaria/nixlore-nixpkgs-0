From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evcxr: fails at runtime with "error renaming libctx.dylib" on Darwin
Date: Sat, 13 Dec 2025 16:59:38 +0000
Message-ID: <470474.c3649621532@nixpkgs.nixlore.dev>
In-Reply-To: <470474@nixpkgs.nixlore.dev>
References: <470474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470474#issuecomment-3649621532
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm betting [this commit](https://github.com/evcxr/evcxr/commit/5a54bbf018a77f49732bf4865bfd5d8bce00b05d) to fix [this issue](https://github.com/evcxr/evcxr/issues/192) is the culprit, as it seems to be looking for the shared library in the build directory.
