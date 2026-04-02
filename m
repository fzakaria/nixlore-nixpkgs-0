From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddev: make docker-buildx available
Date: Thu, 02 Apr 2026 16:25:53 +0000
Message-ID: <494539.c4179014083@nixpkgs.nixlore.dev>
In-Reply-To: <494539@nixpkgs.nixlore.dev>
References: <494539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494539#issuecomment-4179014083
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this actually only broke with 1.25.1 and not 1.25.0. This PR was based on 1.25.0, so the fix was never actually tested because it was not broken to be begun with. 

I've opend a PR https://github.com/NixOS/nixpkgs/pull/506055 to fix this.
