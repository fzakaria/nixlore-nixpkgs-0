From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix eval cycle when doCheck is enabled for cross
Date: Mon, 02 Feb 2026 16:42:40 +0000
Message-ID: <485817.c3836398599@nixpkgs.nixlore.dev>
In-Reply-To: <485817@nixpkgs.nixlore.dev>
References: <485817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485817#issuecomment-3836398599
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem I have with the current approach is that it disables the tests for the native case as well. Maybe we can just `doCheck = buildPlatform == hostPlatform` or so?
