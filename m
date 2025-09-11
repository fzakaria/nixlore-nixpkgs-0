From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dash: add missing test dependency psutil
Date: Thu, 11 Sep 2025 18:37:54 +0000
Message-ID: <441543.c3282201360@nixpkgs.nixlore.dev>
In-Reply-To: <441543@nixpkgs.nixlore.dev>
References: <441543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441543#issuecomment-3282201360
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/438642 the broken [version bump from 3.0.4 to 3.2.0 was reverted](88c1a817fdd6e1bfcbc2e3c320d1c7c0b38e10a6). On current master the build is working again. We should also apply the version bump since this is its fix.
