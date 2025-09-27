From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildKernelModule: init
Date: Sat, 27 Sep 2025 13:34:56 +0000
Message-ID: <443122.c3341717339@nixpkgs.nixlore.dev>
In-Reply-To: <443122@nixpkgs.nixlore.dev>
References: <443122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443122#issuecomment-3341717339
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have experienced quite significant packaging difficulties caused by uncomposable builder functions.  We have not experienced anything similar from hooks.  In the interests of consistency, I think we should always encourage hooks for deduplication of diverse packages unless a strong justification is given for the use of a builder function instead.  I'm not sure putting the kernel version in the version string is such a justification.
