From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-notes: move some things from the nixpkgs changelog to here
Date: Sun, 10 Aug 2025 11:57:31 +0000
Message-ID: <432348.r3103594554@nixpkgs.nixlore.dev>
In-Reply-To: <432348@nixpkgs.nixlore.dev>
References: <432348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432348#pullrequestreview-3103594554
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like there are two kinds of changes here:
- Those were I think they are not NixOS specific at all, I commented on those. Why did you move them to the NixOS release notes?
- The remaining two, which are borderline - they *do* fit into nixpkgs release notes, because they are about breaking changes *in the package*. Arguably the also *must* be in there. But both of them contain hints about how to migrate *when on NixOS*. I'm not sure how to best deal with these in general.
