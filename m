From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] by-name-overlay: enable `structuredAttrs`, `strictDeps` and `parallelBuilding` for some directories
Date: Wed, 04 Feb 2026 15:44:50 +0000
Message-ID: <483445.c3848214247@nixpkgs.nixlore.dev>
In-Reply-To: <483445@nixpkgs.nixlore.dev>
References: <483445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483445#issuecomment-3848214247
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and we do it by "[ratcheting](https://qntm.org/ratchet)" packages forward. This isn't the way.

Then what is? People have zero incentive to do this ratchet unless they are forced. While there is a movement to enable this manually for packages, this is an effort by a small amount of people. If the config option to make it the default ever has a chance to be enabled, there needs to be some way to encourage people beyond just smiling and saying "well that would be nice :)" 

 I don't see how moving from not by-name to by-name is blocking, since you can just enable these attributes then move the packages.
