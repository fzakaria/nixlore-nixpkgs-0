From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Merge coq-modules and rocq-modules derivations
Date: Wed, 22 Jul 2026 16:34:27 +0000
Message-ID: <541797.c5048799588@nixpkgs.nixlore.dev>
In-Reply-To: <541797@nixpkgs.nixlore.dev>
References: <541797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541797#issuecomment-5048799588
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! However, this fix broke the evaluation of `coqPackages` version < 9, because `mathcomp` requires `micromega-plugin`, which doesn't exist there. I've fixed it in a new commit by making the `micromega-plugin` dependency optional, but this may not be the best way. Let me know what you think.
