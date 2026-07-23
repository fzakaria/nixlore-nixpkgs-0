From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Merge coq-modules and rocq-modules derivations
Date: Thu, 23 Jul 2026 06:57:59 +0000
Message-ID: <541797.c5055409225@nixpkgs.nixlore.dev>
In-Reply-To: <541797@nixpkgs.nixlore.dev>
References: <541797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541797#issuecomment-5055409225
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! However, this fix broke the evaluation of `coqPackages` version < 9, because `mathcomp` requires `micromega-plugin`, which doesn't exist there. I've fixed it in a new commit by making the `micromega-plugin` dependency optional, but this may not be the best way. Let me know what you think.

Thanks, LGTM
