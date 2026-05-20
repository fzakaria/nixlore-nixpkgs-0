From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetchMinimal: allow downstream overrides
Date: Wed, 20 May 2026 00:01:18 +0000
Message-ID: <521148.c4493226735@nixpkgs.nixlore.dev>
In-Reply-To: <521148@nixpkgs.nixlore.dev>
References: <521148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521148#issuecomment-4493226735
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. Something else that worries me a bit: I don't think `fastfetch.minimal` will be cached by Hydra. You can see that the evaluation summary says `Package: added 0, removed 1, changed 0`. (But building fastfetch is probably trivial enough, so it doesn't matter?)

Otherwise, LGTM.
