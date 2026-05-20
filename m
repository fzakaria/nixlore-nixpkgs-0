From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beszel: fix Darwin build
Date: Wed, 20 May 2026 15:33:28 +0000
Message-ID: <522076.c4499988522@nixpkgs.nixlore.dev>
In-Reply-To: <522076@nixpkgs.nixlore.dev>
References: <522076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522076#issuecomment-4499988522
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM so far!
> I guess adding `__darwinAllowLocalNetworking = true;` wouldn't hurt?

Yep, looks like Michael already did and pushed to this branch; see his `nixpkgs-review` result above.
