From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tailscale: 1.104.4 -> 1.104.5
Date: Tue, 03 Nov 2026 17:26:35 +0000
Message-ID: <582547.c6610875595@nixpkgs.nixlore.dev>
In-Reply-To: <582547@nixpkgs.nixlore.dev>
References: <582547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582547#issuecomment-6610875595
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, an improvement I'd like to see would be fetching a single goModules FOD for the tailscale package and all the tests, since currently it fetches a separate, but mostly identical, deps fod for every set of tests, which is a bunch of duplicated space and effort for no reason(at least from what it seems to me). Maybe not a change for this PR, but something to keep in mind for the future
