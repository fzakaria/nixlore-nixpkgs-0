From: "MaxWipfli" <MaxWipfli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pypy: make CFFI builds find libsqlite3
Date: Fri, 15 Aug 2025 14:40:32 +0000
Message-ID: <431707.c3191663630@nixpkgs.nixlore.dev>
In-Reply-To: <431707@nixpkgs.nixlore.dev>
References: <431707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431707#issuecomment-3191663630
X-GitHub-Login: MaxWipfli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PyPy considers their 2.7 implementation a going concern, right? I assume they means they're taking maintenance responsibility for the standard library too? Has this been reported upstream for them to backport the fix?

Yes, they say: ["PyPy will always support 2.7 since RPython is written for it."](https://doc.pypy.org/en/latest/faq.html#which-python-versions-does-pypy-implement) No, I have not reported this upstream. I will look into that.

Probably, I should also look into the other CPython 2.7 patches we have and check which of those apply to the standard library (and are thus potentially relevant for PyPy).
