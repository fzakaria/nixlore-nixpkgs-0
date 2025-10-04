From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] python3Packages.cfn-lint: skip failing tests
Date: Sat, 04 Oct 2025 10:29:04 +0000
Message-ID: <448504.c3368107411@nixpkgs.nixlore.dev>
In-Reply-To: <448504@nixpkgs.nixlore.dev>
References: <448504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448504#issuecomment-3368107411
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rebuild count is high, but the package cannot currently be rebuilt on release-25.05 and blocks a large number of reverse dependencies.
