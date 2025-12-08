From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] travis: 1.9.1 -> 1.14.0; regenerate lockfile
Date: Mon, 08 Dec 2025 01:17:49 +0000
Message-ID: <467319.c3624059662@nixpkgs.nixlore.dev>
In-Reply-To: <467319@nixpkgs.nixlore.dev>
References: <467319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467319#issuecomment-3624059662
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odd it didn't happen when I tested it, but I can reproduce this problem. Looks like ruby/json#752? I'll look more into fixing it.
