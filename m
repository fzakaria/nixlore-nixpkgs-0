From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest: don't wrap binaries
Date: Fri, 22 Aug 2025 20:36:46 +0000
Message-ID: <435749.c3215570239@nixpkgs.nixlore.dev>
In-Reply-To: <435749@nixpkgs.nixlore.dev>
References: <435749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435749#issuecomment-3215570239
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you base your change on a merge base of staging and master you are less likely to run into unrelated breakages and probably have more of the cache you don't invalidate pre-populated.
