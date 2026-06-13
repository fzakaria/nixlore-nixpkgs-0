From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.plover: fix plover_build_utils for GUI plugins
Date: Sat, 13 Jun 2026 19:35:07 +0000
Message-ID: <531389.c4699568384@nixpkgs.nixlore.dev>
In-Reply-To: <531389@nixpkgs.nixlore.dev>
References: <531389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531389#issuecomment-4699568384
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I adjusted `python3Packages.plover-combo`'s import test to test the module that provides the Plover entry points, so that all provided modules will get covered under the import tests (directly or indirectly).
