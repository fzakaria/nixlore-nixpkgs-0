From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Tue, 04 Nov 2025 15:38:27 +0000
Message-ID: <432957.c3486634894@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#issuecomment-3486634894
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can run eval locally as well, just do `nix-build ci -A eval.singleSystem`.

Also you should be able to just try to eval `ronin.meta` or so (with checkMeta enabled I assume) to get the same warning?
