From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: assert that `env` is an attrset
Date: Fri, 18 Jul 2025 12:53:51 +0000
Message-ID: <426211.c3089396543@nixpkgs.nixlore.dev>
In-Reply-To: <426211@nixpkgs.nixlore.dev>
References: <426211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426211#issuecomment-3089396543
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hydra does build packages with no `meta.platforms`. If the CI eval mismatches that it's a bug.

OK, I will look into that. In any case, this is an existing issue, not caused by this PR at all. I have seen this for quite a while already. I remember reading somewhere that hydra needs `meta.platforms` and thus concluded this to be the case. But apparently that's not true and these packages (without meta platform) are lost somewhere else along the way.
