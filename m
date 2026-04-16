From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "signal-desktop: deprecate commandLineArgs override"
Date: Thu, 16 Apr 2026 18:18:18 +0000
Message-ID: <510420.c4262421275@nixpkgs.nixlore.dev>
In-Reply-To: <510420@nixpkgs.nixlore.dev>
References: <510420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510420#issuecomment-4262421275
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could add myself as a maintainer for this package if that makes you feel better.

That does not make self-merges more acceptable.


> Does it really break anything? This change only adds a warning so I thought it's safe to backport.

Arguably a warning still can be a breaking change, that's the only reason I think this PR can be considered valid. Unless there's a valid reason like security to override the breakage, if (say) warnings are treated as errors then it is unnecessary breakage. Otherwise, this is better handled as a question on discourse.nixos.org or something.
