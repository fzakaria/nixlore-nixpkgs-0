From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Heroic: fix helper programs
Date: Tue, 12 Aug 2025 22:32:47 +0000
Message-ID: <432183.c3181229094@nixpkgs.nixlore.dev>
In-Reply-To: <432183@nixpkgs.nixlore.dev>
References: <432183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432183#issuecomment-3181229094
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Everything functioning correctly as far as I can tell.
> 
> What's the maintenance you have in mind for all these different package versions? I can see things getting out of hand quickly with all the updates done to these components.

My plan is to manually bump them when Heroic releases come out, and see how that goes.

> A bit out of my wheelhouse on this. Trying to understand if this is the best approach for the Heroic package. It just feels like there might be an easier way to do this. I looked around nixpkgs to see other examples of 'latest' vs. 'versioned' components. There are packages like `podofo` and `uhttpmock` which have distinct packages per version. In `openrct2`, the dependencies are built into the same derivation (though those are just `fetchurl`).

I think embedded derivations is generally discouraged.  It would also make it difficult (or at least awkward) to override any of the package versions, and these packages can potentially be used outside of Heroic.
