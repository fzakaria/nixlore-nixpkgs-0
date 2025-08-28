From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.postgrest: fix build; 13.04 -> 13.0.5
Date: Thu, 28 Aug 2025 11:02:54 +0000
Message-ID: <437501.c3233030807@nixpkgs.nixlore.dev>
In-Reply-To: <437501@nixpkgs.nixlore.dev>
References: <437501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437501#issuecomment-3233030807
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin builds currently fail for `warp` in the tests with `Network.SendFile.MacOS.sendloopHeader: permission denied (Operation not permitted)`. That's a sandbox related failure, this should build fine on hydra.

We can either ignore it or disable the tests on darwin for warp.
