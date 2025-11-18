From: "scarlet-storm" <scarlet-storm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dynaconf: Fix spurious check failures
Date: Tue, 18 Nov 2025 09:14:35 +0000
Message-ID: <440338.c3546374809@nixpkgs.nixlore.dev>
In-Reply-To: <440338@nixpkgs.nixlore.dev>
References: <440338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440338#issuecomment-3546374809
X-GitHub-Login: scarlet-storm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing tests were disabled in #443164, instead of disabling parallel tests.
Since the build failures are anyways fixed, closing this
