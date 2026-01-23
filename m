From: "maxdexh" <maxdexh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustup: updating system rustup causes toolchains in ~./.rustup/toolschain to point to the old rustup
Date: Fri, 23 Jan 2026 19:39:03 +0000
Message-ID: <473661.c3792030337@nixpkgs.nixlore.dev>
In-Reply-To: <473661@nixpkgs.nixlore.dev>
References: <473661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473661#issuecomment-3792030337
X-GitHub-Login: maxdexh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yeah i can confirm that reinstalling the toolchain does fix it:

It's also a good idea to delete `~/.local/share/cargo` and `~/.local/share/rustup` whenever you get weird behavior from the compiler. I had an issue where using any *newly* installed toolchain to compile one of my projects would result in a binary that fails with "cannot open shared object file" and it took me way too long to realize what was going on.
