From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-26.05] Firefox: 161.0.1 -> 162.0; nss_latest: 3.133 -> 3.134
Date: Thu, 10 Dec 2026 03:53:22 +0000
Message-ID: <599772.c7574400834@nixpkgs.nixlore.dev>
In-Reply-To: <599772@nixpkgs.nixlore.dev>
References: <599772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599772#issuecomment-7574400834
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested as `nixosTests.firefox` on x86_64-linux; built `firefox` and `firefox-esr` on aarch64-darwin; confirmed `firefox` runs and shows menu item icons as expected on Darwin; `firefox-esr-140` is pre-cached.
