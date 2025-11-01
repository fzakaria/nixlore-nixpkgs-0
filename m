From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: PURL fetcher introduction
Date: Sat, 01 Nov 2025 12:02:47 +0000
Message-ID: <454333.c3476309799@nixpkgs.nixlore.dev>
In-Reply-To: <454333@nixpkgs.nixlore.dev>
References: <454333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454333#issuecomment-3476309799
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Considering you're adding stuff to `meta` which is performance critical this needs to be performance regression tested. Since the transition to Github Actions we no longer have a CI which performs those checks so this needs to be done manually.
> 
> Just quickly eyeballing this I'm _really_ not happy how many array-ish types like attrsets & lists this seems to be using all over the place.

there was a lengthy discussion about the performance and improvements which have been implemented - in https://github.com/NixOS/nixpkgs/pull/421125

did you considered this / checked this already?
