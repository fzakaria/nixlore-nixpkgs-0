From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule.goModules: enable strictDeps, __structuredAttrs
Date: Sun, 06 Sep 2026 17:13:12 +0000
Message-ID: <555294.c5560830943@nixpkgs.nixlore.dev>
In-Reply-To: <555294@nixpkgs.nixlore.dev>
References: <555294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555294#issuecomment-5560830943
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually going to draft this for now. I've learned of `testers.invalidateFetcherByDrvHash` which is what we need to test this further. 

I'm going to add a few of those tests for buildGoModule (we really should have them regardless of the outcome of this PR), then revisit this.
