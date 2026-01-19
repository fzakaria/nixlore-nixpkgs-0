From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] treewide: remove superfluous pythonOlder "3.9"
Date: Mon, 19 Jan 2026 13:28:14 +0000
Message-ID: <481332.c3768342670@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332#issuecomment-3768342670
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: while not marking as `recurseForDerivations`, `python310Packages` are still there

which means that `pythonOlder "3.10"` is useless but `pythonOlder "3.11"` isn't.
