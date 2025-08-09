From: "utopiatopia" <utopiatopia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cemu-ti: linker error on aarch64-darwin
Date: Sat, 09 Aug 2025 06:28:22 +0000
Message-ID: <429216.c3170411179@nixpkgs.nixlore.dev>
In-Reply-To: <429216@nixpkgs.nixlore.dev>
References: <429216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429216#issuecomment-3170411179
X-GitHub-Login: utopiatopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly enough, this issue fixed itself recently. After seeing your comment, I retried and it worked perfectly. Later tonight, I'll add a PR to allow `aarch64-darwin` and mark `x86_64-darwin` as not broken. Thanks for the tip!
