From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/run0: add options for persistent authentication
Date: Tue, 23 Jun 2026 09:22:26 +0000
Message-ID: <533341.c4777701120@nixpkgs.nixlore.dev>
In-Reply-To: <533341@nixpkgs.nixlore.dev>
References: <533341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533341#issuecomment-4777701120
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe we could also add an alias for the expirationSeconds of polkit to tie it all together in the `persistentAuth` options

I don't think that is a good idea, as it'd suggest it applies specifically for run0, which it doesn't.
