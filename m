From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angle: fix pkgsStatic.angle
Date: Thu, 21 May 2026 16:12:56 +0000
Message-ID: <522685.r4338648907@nixpkgs.nixlore.dev>
In-Reply-To: <522685@nixpkgs.nixlore.dev>
References: <522685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522685#pullrequestreview-4338648907
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks.

+1 on the suggestion.

Original nix can be put back swapping `${stdenv.hostPlatform.extensions.sharedLibrary}` for `${stdenv.hostPlatform.extensions.library}`
