From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] run0-sudo-shim: 1.3.1 -> 1.4.2
Date: Wed, 01 Jul 2026 06:25:17 +0000
Message-ID: <537139.c4850883114@nixpkgs.nixlore.dev>
In-Reply-To: <537139@nixpkgs.nixlore.dev>
References: <537139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537139#issuecomment-4850883114
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it makes even more sense in your CI checks

I'd agree, but i don't think i can do that easily. I'd have to check whether the latest tag matches what is in Cargo.toml, the package in the flake just reuses what is defined in Cargo.toml already.
