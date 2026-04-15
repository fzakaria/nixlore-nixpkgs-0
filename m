From: "cavebatsofware" <cavebatsofware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Wed, 15 Apr 2026 03:10:31 +0000
Message-ID: <482821.c4248847734@nixpkgs.nixlore.dev>
In-Reply-To: <482821@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#issuecomment-4248847734
X-GitHub-Login: cavebatsofware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matteo-pacini I updated this to work with darwin relaxed mode but strict / enabled will not work without a bypass of the signature. I think the nature of strict may eliminate the real need for this feature but I'll leave that judgement up to the group. I don't see any way to make this work under strict yet.

EDIT: I added a bypass argument "allowMissingVsceSign" for cases where signing cannot happen for whatever reason.
