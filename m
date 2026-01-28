From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkwarden: 2.13.4 -> 2.13.5
Date: Wed, 28 Jan 2026 09:43:23 +0000
Message-ID: <483764.c3810147297@nixpkgs.nixlore.dev>
In-Reply-To: <483764@nixpkgs.nixlore.dev>
References: <483764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483764#issuecomment-3810147297
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure what I am doing wrong here, I specified 2.13.5 as the tag but it still seems to pull 2.13.4.
> 
> `/nix/store/jsjidnwxdbb224c07s4syiwaw48q8cn9-linkwarden-2.13.5/share/linkwarden/apps/web/package.json` still shows version 2.13.4.

Hii, I checked the source fetch for `v2.13.5`. It resolves to different commit from `v2.13.4`, so the `fetchFromGitHub` hash also needs updating.
