From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add CUDA changes to 25.11 release notes
Date: Wed, 29 Oct 2025 01:27:42 +0000
Message-ID: <456510.c3459273879@nixpkgs.nixlore.dev>
In-Reply-To: <456510@nixpkgs.nixlore.dev>
References: <456510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456510#issuecomment-3459273879
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To me, this is very much a desirable trade-off

NGL, I'm leaning towards the same conclusion...

> we only get dumb attribute set update behavior, so it's last entry wins (and no recursive merging)

H'm, well that's a detail of `top-level/variants.nix` implementation, which only exists to group aliases waiting for removal in the first place
