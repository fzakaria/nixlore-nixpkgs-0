From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.customisation: add `getFinalPassthruWith` for unified missing `finalAttrs.passthru.<attr>` handling
Date: Wed, 08 Oct 2025 13:57:32 +0000
Message-ID: <446760.c3381676873@nixpkgs.nixlore.dev>
In-Reply-To: <446760@nixpkgs.nixlore.dev>
References: <446760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446760#issuecomment-3381676873
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Due to the SC election, I haven't had a chance to look at this.

No hurry.

This kind of interface design takes time to gather broader inputs and consensus. We might also update the fixed-point arguments documentation afterward. In addition, backporting this function and substituting existing warning/throwing causes no rebuilds.
