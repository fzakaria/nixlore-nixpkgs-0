From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhsenv-bubblewrap: use `hostPlatform.is64bit` for `$out/usr/lib`
Date: Thu, 11 Dec 2025 00:35:28 +0000
Message-ID: <469758.c3639518956@nixpkgs.nixlore.dev>
In-Reply-To: <469758@nixpkgs.nixlore.dev>
References: <469758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469758#issuecomment-3639518956
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: cannot coerce null to a string: null
> -- https://github.com/NixOS/nixpkgs/actions/runs/20117831383/job/57731403945?pr=469758#step:7:427

Ah, yes. That's another potential issue with `hostPlatform.libDir`. On non-linux systems it is `null`.
