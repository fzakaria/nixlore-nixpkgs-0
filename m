From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] wolfssl: 5.8.2 -> 5.8.4
Date: Sun, 28 Dec 2025 21:51:37 +0000
Message-ID: <474708.c3695075296@nixpkgs.nixlore.dev>
In-Reply-To: <474708@nixpkgs.nixlore.dev>
References: <474708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474708#issuecomment-3695075296
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All failures are due to `python313Packages.beautifulsoup4` and `python313Packages.twisted` failing on staging-25.11.
