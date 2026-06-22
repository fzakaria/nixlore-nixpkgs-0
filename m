From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune_3: 3.21.1 -> 3.24.0
Date: Mon, 22 Jun 2026 11:26:00 +0000
Message-ID: <525323.c4767758015@nixpkgs.nixlore.dev>
In-Reply-To: <525323@nixpkgs.nixlore.dev>
References: <525323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525323#issuecomment-4767758015
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @vbgl says that consumers can use more recent version of dune than dependencies. In that case, we could try the following plan:

This is not true. They should be the same version. When we install a package there is a manifest `dune-package` that encodes the dune version said package was built and installed with. If you try to consume this with a newer version of dune, dune will not allow it.
