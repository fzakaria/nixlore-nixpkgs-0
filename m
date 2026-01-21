From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.exiv2: 0.17.5 -> 0.18.0
Date: Wed, 21 Jan 2026 17:32:13 +0000
Message-ID: <482094.r3688519563@nixpkgs.nixlore.dev>
In-Reply-To: <482094@nixpkgs.nixlore.dev>
References: <482094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482094#pullrequestreview-3688519563
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the tests are already fixed upstream, you might wanna consider bumping to an unstable commit instead.

Also, pytest is compatible with unittest, so in most cases you can just use `pytestCheckHook` and `disabledTests` etc. should work just fine.
