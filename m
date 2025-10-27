From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/pinned: update
Date: Mon, 27 Oct 2025 07:56:28 +0000
Message-ID: <450451.c3449945601@nixpkgs.nixlore.dev>
In-Reply-To: <450451@nixpkgs.nixlore.dev>
References: <450451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450451#issuecomment-3449945601
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So fixing the report worked. The report still shows that Nix 2.32 had a performance regression. While the git version doesn't show this regression, I checked the commit for it - and this is included in 2.32 already, i.e. the git version is older than the tag. Thus, this regression is probably not fixed, yet.
