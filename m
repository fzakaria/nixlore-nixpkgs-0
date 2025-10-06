From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: build with --enable-default-pie configure option
Date: Mon, 06 Oct 2025 20:47:33 +0000
Message-ID: <439314.c3374035888@nixpkgs.nixlore.dev>
In-Reply-To: <439314@nixpkgs.nixlore.dev>
References: <439314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439314#issuecomment-3374035888
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test is assuming non-ASLRed instruction pointers, https://github.com/gentoo/gentoo/blob/master/dev-debug/ltrace/files/ltrace-0.7.3-print-test-pie.patch fixes it. I can put up a PR later.
