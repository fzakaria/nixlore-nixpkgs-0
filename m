From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] balatro: rename conflicting src attribute
Date: Mon, 24 Aug 2026 05:32:47 +0000
Message-ID: <555316.c5391132967@nixpkgs.nixlore.dev>
In-Reply-To: <555316@nixpkgs.nixlore.dev>
References: <555316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555316#issuecomment-5391132967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Renaming a prop is a breaking change. Anyone who was using the old one will get build failures if you change the derivation under them.

We take breaking changes a bit light, we are no hardcode semver ultras. It makes sense to backport here as otherwise the OOB UX is pretty bad.
