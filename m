From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxscript: disable flaky cuda tests
Date: Sat, 07 Feb 2026 12:03:27 +0000
Message-ID: <484764.c3864372064@nixpkgs.nixlore.dev>
In-Reply-To: <484764@nixpkgs.nixlore.dev>
References: <484764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484764#issuecomment-3864372064
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No. There's no such thing as (cross-platform) "wide-enough yet relevant" tolerances, nor can is it the physical reality that library author would care, and the liability is with the harness. The liability is with pytest, which advertises the inapplicable frameworks, and with those who run it (us). We'll see a lot more of these cases very soon
