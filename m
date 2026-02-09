From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.10 removal
Date: Mon, 09 Feb 2026 21:42:07 +0000
Message-ID: <488818.c3874018125@nixpkgs.nixlore.dev>
In-Reply-To: <488818@nixpkgs.nixlore.dev>
References: <488818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488818#issuecomment-3874018125
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once `python310` has been removed, we should re-run the script from https://github.com/NixOS/nixpkgs/pull/479090 to remove `disabled = pythonOlder "3.11"`.
