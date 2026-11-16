From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sassc: enable strictDeps, enable structuredAttrs, modernize
Date: Mon, 16 Nov 2026 16:43:28 +0000
Message-ID: <589017.c6922771021@nixpkgs.nixlore.dev>
In-Reply-To: <589017@nixpkgs.nixlore.dev>
References: <589017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589017#issuecomment-6922771021
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the policy of merging into staging vs master?

PRs that cause a large number of rebuilds (500+) should go to staging as to not stress CI too much. Cf. the table at the bottom of https://nixos.github.io/release-wiki/Release-Process.html .
