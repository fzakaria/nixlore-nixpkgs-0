From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dspy: init at 3.2.1
Date: Wed, 05 Aug 2026 09:36:15 +0000
Message-ID: <542504.c5190125162@nixpkgs.nixlore.dev>
In-Reply-To: <542504@nixpkgs.nixlore.dev>
References: <542504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542504#issuecomment-5190125162
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the Darwin build failure by skipping the Darwin build for now. Opened https://github.com/NixOS/nixpkgs/pull/549466 (against `staging`) to fix the root issue, once that lands we can re-enable the Darwin build.
