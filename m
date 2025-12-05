From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glpk: fix build with gcc15
Date: Fri, 05 Dec 2025 20:12:11 +0000
Message-ID: <468113.c3618434922@nixpkgs.nixlore.dev>
In-Reply-To: <468113@nixpkgs.nixlore.dev>
References: <468113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468113#issuecomment-3618434922
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ghpzin I've edited your commit to use `fetchDebianPatch` instead, and I've verified that the patch hash didn't change. Let me know if you're OK with the change and I'll merge it.
