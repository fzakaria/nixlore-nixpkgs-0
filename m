From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmscon: 10.0.3 -> 10.0.4
Date: Tue, 06 Oct 2026 00:16:22 +0000
Message-ID: <567032.r5422279155@nixpkgs.nixlore.dev>
In-Reply-To: <567032@nixpkgs.nixlore.dev>
References: <567032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567032#pullrequestreview-5422279155
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure was reported in https://github.com/kmscon/kmscon/issues/539 and fixed in https://github.com/kmscon/kmscon/commit/153db63d679df719a99dd36505f9c2f55d9c59f6. Your call whether we should pick up that patch or wait until the next release, but I think we shouldn't remove the feature (and definitely not the NixOS option, we don't remove those without adding a `mkRemovedOptionModule` in the right place).
