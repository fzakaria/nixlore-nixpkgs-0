From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-cli: 2.75.0 -> 2.76.0
Date: Wed, 20 Aug 2025 10:54:49 +0000
Message-ID: <432016.c3205589519@nixpkgs.nixlore.dev>
In-Reply-To: <432016@nixpkgs.nixlore.dev>
References: <432016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432016#issuecomment-3205589519
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @katexochen how about `symlinkJoin` of python dependencies ?

You mean symlinkJoin all dependencies? I tried to join the azure-mgmt-resource-* dependencies, that didn't work.
