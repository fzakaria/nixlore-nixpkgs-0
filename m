From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] graphest: use static libs from this package set
Date: Wed, 18 Nov 2026 22:07:08 +0000
Message-ID: <590091.r5965944289@nixpkgs.nixlore.dev>
In-Reply-To: <590091@nixpkgs.nixlore.dev>
References: <590091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590091#pullrequestreview-5965944289
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't the default value of `withStatic` be `stdenv.hostPlatform.isStatic`?

Effectively it should be the same as using `pkgsStatic`. I didn't think of the evaluation overhead when I packaged it. I will approve once I get to my computer and test it.
