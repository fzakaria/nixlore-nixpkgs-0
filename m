From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: move lib-tests into regular nixpkgs tests attrs set
Date: Mon, 15 Dec 2025 21:04:35 +0000
Message-ID: <471130.c3657597524@nixpkgs.nixlore.dev>
In-Reply-To: <471130@nixpkgs.nixlore.dev>
References: <471130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471130#issuecomment-3657597524
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you want to do that because you saw the lib tests fail on different platforms? Or just for consistency?

In general, we already run the lib tests in the `Build` jobs in GHA. We only do it for x86_64-linux, because we didn't see much use of doing it across all platforms.
