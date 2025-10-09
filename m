From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bpftrace
Date: Thu, 09 Oct 2025 21:17:00 +0000
Message-ID: <450444.c3387516461@nixpkgs.nixlore.dev>
In-Reply-To: <450444@nixpkgs.nixlore.dev>
References: <450444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450444#issuecomment-3387516461
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks

I see the default llvm version has been updated, and our old bpftrace version doesn't use it

I was trusting the autoupdate to keep bpftrace on track but it's missing a dep on upgrade, I'll open a PR to bump the version, that should fix it.
