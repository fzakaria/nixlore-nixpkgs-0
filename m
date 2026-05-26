From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl{,Minimal}: patch shebang of wcurl script with host runtimeShell
Date: Tue, 26 May 2026 17:02:51 +0000
Message-ID: <493004.c4546583674@nixpkgs.nixlore.dev>
In-Reply-To: <493004@nixpkgs.nixlore.dev>
References: <493004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493004#issuecomment-4546583674
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, oops, I forgot about `runtimeShellPackage`.

`outputChecks` is the new namespace for setting checks, and the `bin` is specifying which output to check.

I thin the more general solution might cause more issues than it solves, but I would need to do a mass build to check.
