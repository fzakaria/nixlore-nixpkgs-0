From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixPackageSets.git: 2.94.0-pre-20250807_8bbd5e1d0df9 -> 2.94.0-pre-20250815_86303ffb057e
Date: Fri, 19 Sep 2025 05:57:10 +0000
Message-ID: <434186.c3310705006@nixpkgs.nixlore.dev>
In-Reply-To: <434186@nixpkgs.nixlore.dev>
References: <434186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434186#issuecomment-3310705006
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not blocking. The current state does not introduce TOML-related regressions compared to the previous version (other than the removal of the timestamp parsing experimental feature if you want to count that, but that's a deliberate upstream change and not touched by the patch). Support for toml11 4 can wait for the next `lixPackageSets.git` bump while the toml11 update makes its way through staging.
