From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] haskellPackages: stackage LTS 24.36 -> LTS 24.38
Date: Sun, 03 May 2026 10:28:00 +0000
Message-ID: <510883.c4365950564@nixpkgs.nixlore.dev>
In-Reply-To: <510883@nixpkgs.nixlore.dev>
References: <510883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510883#issuecomment-4365950564
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > bumping to Stackage Nightly.
> 
> That sounds like it could take a while to stabilize? I'm wondering if we should first do a round for these sweeping changes
> 
> * [haskellPackages.mkDerivation: prepare for structuredAttrs #502579](https://github.com/NixOS/nixpkgs/pull/502579)
> 
> * [haskellPackages: prepare for enabling strictDeps #511229](https://github.com/NixOS/nixpkgs/pull/511229)

Assuming that the next iteration won't make it into the stable branch anyway, I feel like we can just do these together with the Nightly bump.
