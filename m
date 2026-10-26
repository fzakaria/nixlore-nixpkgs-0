From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: add configure target for aarch64
Date: Mon, 26 Oct 2026 09:35:24 +0000
Message-ID: <574615.c6412785274@nixpkgs.nixlore.dev>
In-Reply-To: <574615@nixpkgs.nixlore.dev>
References: <574615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574615#issuecomment-6412785274
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently running build for OpenSSL 3.5 and 4.1 with different target architectures. I don't know how long this will take. All architecture target strings mentioned here are included in the OpenSSL configure system. If this doesn't finish in time, we can either restrict the fix to ARM64 only or live with the (low) risk of defining settings OpenSSL also already defines for this.
