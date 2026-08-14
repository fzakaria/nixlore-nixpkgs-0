From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Fri, 14 Aug 2026 16:40:21 +0000
Message-ID: <530138.c5295810909@nixpkgs.nixlore.dev>
In-Reply-To: <530138@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#issuecomment-5295810909
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is merging the PR into the target branch and building on top of that, so it would be broken if we merge the PR. Try rebasing on master and than you should see the same when invalidating the hash.
