From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: avoid manual throw
Date: Mon, 21 Jul 2025 14:29:28 +0000
Message-ID: <426878.r3038372028@nixpkgs.nixlore.dev>
In-Reply-To: <426878@nixpkgs.nixlore.dev>
References: <426878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426878#pullrequestreview-3038372028
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This pull request moves the unsupported-system error into the general system checking mechanism, and I feel this is the right thing to do.

If we can keep the `throw` where it doesn't hurt, it would be good, but besides that, I approve this pull request.
