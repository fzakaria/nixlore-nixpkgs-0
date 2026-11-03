From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: avoid rebuild for `stdenv.targetPlatform.libc = "picolibc"`
Date: Tue, 03 Nov 2026 18:09:09 +0000
Message-ID: <582560.c6611770216@nixpkgs.nixlore.dev>
In-Reply-To: <582560@nixpkgs.nixlore.dev>
References: <582560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582560#issuecomment-6611770216
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird. I put that check in place _because_ I was cross-compiling `picolibc` & since they are using Meson it required Python which require OpenSSL which was had a check of like `isGCC` which popped the laziness chain. Maybe something did change that *does* make this work?
