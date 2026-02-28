From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.accelerate: disable test that fails on Darwin
Date: Sat, 28 Feb 2026 08:42:55 +0000
Message-ID: <494591.r3870259262@nixpkgs.nixlore.dev>
In-Reply-To: <494591@nixpkgs.nixlore.dev>
References: <494591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494591#pullrequestreview-3870259262
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I came across this too. It's very puzzling that such an `ImportError` can appear randomly depending on how the package build is invoked... Would be worth further investigation.

Reviewed-by: GaetanLepage <GaetanLepage@users.noreply.github.com>
