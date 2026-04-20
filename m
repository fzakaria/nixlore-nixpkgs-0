From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, appimageTools: support finalAttrs
Date: Mon, 20 Apr 2026 12:54:47 +0000
Message-ID: <498806.c4280912845@nixpkgs.nixlore.dev>
In-Reply-To: <498806@nixpkgs.nixlore.dev>
References: <498806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498806#issuecomment-4280912845
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't able to run a full nixpkgs-review on this because downloading all the appimages consumes quite a lot of disk space... But if I remember correctly my friend managed to run it in its entirety and had no build failures. I personally tested launching `osu-lazer-bin`, and overriding worked fine with it.

The only issue I had was with `pixinsight`, which I fixed in the third commit of this PR.
