From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune_3: 3.21.1 -> 3.24.0
Date: Mon, 22 Jun 2026 11:43:08 +0000
Message-ID: <525323.c4767884164@nixpkgs.nixlore.dev>
In-Reply-To: <525323@nixpkgs.nixlore.dev>
References: <525323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525323#issuecomment-4767884164
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the wrong information then, and thanks for the clarification. So things are worse than what I remembered.

Yes, Dune 3.23 is in. The regressions have not been addressed, just worked around by pinning **globally** dune to 3.21 for Coq 8.20. I’m not sure this particular issue can be solved at the packaging level: as Rodolphe mentioned on the dune issue, the feature has been removed.

> I would like to be able to use updated version

This is easy to do: just override locally and voilà.
