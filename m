From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python2Packages.buildPytonPackage: restructure with lib.extendMkDerivation
Date: Wed, 29 Apr 2026 21:17:42 +0000
Message-ID: <481423.c4347576169@nixpkgs.nixlore.dev>
In-Reply-To: <481423@nixpkgs.nixlore.dev>
References: <481423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481423#issuecomment-4347576169
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested backporting to release-25.11 at PR #514861. `python3Packages.six` evaluation there went successfully.
- #514861

If the CI evaluation results for that PR goes well, I think we should be good to go.

Update:
The CI evaluation results show no evaluation changes.
