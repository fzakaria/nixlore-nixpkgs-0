From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix eval cycle when doCheck is enabled for cross
Date: Mon, 02 Feb 2026 08:46:04 +0000
Message-ID: <485817.c3833780161@nixpkgs.nixlore.dev>
In-Reply-To: <485817@nixpkgs.nixlore.dev>
References: <485817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485817#issuecomment-3833780161
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't the cycle just mean that we need to add some more dependencies to the list of dependencies for iserv-proxy, for which the external interpreter is disabled? Aka those needed for the tests. It feels like the wrong thing to do to just disable tests in that case.
