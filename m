From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python-updates] haskell.compiler.*: fix user's guide build with Sphinx 9
Date: Thu, 29 Jan 2026 00:23:44 +0000
Message-ID: <484745.c3814635630@nixpkgs.nixlore.dev>
In-Reply-To: <484745@nixpkgs.nixlore.dev>
References: <484745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484745#issuecomment-3814635630
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That check had been broken since August, until it was fixed yesterday in 40d295d46d18ac735b85da3cd42af22af9273b2a.

It looks like it's broken on python-updates. I'll start a bisect.
