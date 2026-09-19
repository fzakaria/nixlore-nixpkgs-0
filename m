From: "fstracke" <fstracke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hamlib: rigctld `send_raw` Stack Out-of-Bounds Write and Uninitialized Memory Disclosure
Date: Sat, 19 Sep 2026 13:06:48 +0000
Message-ID: <564516.c5742119728@nixpkgs.nixlore.dev>
In-Reply-To: <564516@nixpkgs.nixlore.dev>
References: <564516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564516#issuecomment-5742119728
X-GitHub-Login: fstracke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merged. Thanks, @numinit. The security exposure should be cleared with this. However, it might be worth thinking about dropping hamlib_3 entirely. Though it was not exposed this time, there are no more updates to that version and no security audits or fixes. As such, it really is a walking security hazard. Might upgrade packages and drop it on master. Then it's rolled out nicely with 26.11.
