From: "roman-16" <roman-16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] proton-cli: 2.2.3 -> 3.4.0
Date: Sat, 05 Sep 2026 16:01:51 +0000
Message-ID: <553470.c5553025631@nixpkgs.nixlore.dev>
In-Reply-To: <553470@nixpkgs.nixlore.dev>
References: <553470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553470#issuecomment-5553025631
X-GitHub-Login: roman-16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retargeted to 3.4.0 and force-pushed, sorry for the churn - needs another look.

`package.nix` is the same as you approved apart from version and hashes, plus a commit fixing up `meta.description` to match the manual and pointing `homepage` at upstream's docs site. The release note now covers the 3.0.0 and 3.4.0 breaking changes too.

`nixpkgs-review` green on x86_64-linux.
