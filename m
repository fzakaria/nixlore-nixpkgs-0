From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang/cmake: scanning for modules fail
Date: Fri, 28 Nov 2025 05:22:42 +0000
Message-ID: <452260.c3587961429@nixpkgs.nixlore.dev>
In-Reply-To: <452260@nixpkgs.nixlore.dev>
References: <452260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452260#issuecomment-3587961429
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does [#462747](https://github.com/NixOS/nixpkgs/pull/462747) fix this issue? [#445095](https://github.com/NixOS/nixpkgs/pull/445095) changed the way libc++ headers are made available in the wrapper, which broke `clang-scan-deps`.

I don't believe it does. I've tried testing against those new changes and I'm still seeing the `fatal error: `` file not found` errors when using ninja with cmake (and therefore with cmake enabling clang module scanning via `clang-scan-deps`)
