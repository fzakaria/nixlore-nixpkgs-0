From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `postgresql`: fix overrides being forgotten on `withPackages`
Date: Wed, 11 Feb 2026 08:38:29 +0000
Message-ID: <488692.r3783484934@nixpkgs.nixlore.dev>
In-Reply-To: <488692@nixpkgs.nixlore.dev>
References: <488692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488692#pullrequestreview-3783484934
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Right, my bad. I forgot about the changes to the wrapper - the whole "jit is packaged as an extension" was introduced much later. Seems like we made the `this` construct redundant that way.

Nice, this will also allow some other simplifications / clean-up on top - but that doesn't need to be part of this PR.

Did not test extensively, but the diff now makes sense to me.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
