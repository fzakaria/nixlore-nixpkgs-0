From: "Phantomwise" <Phantomwise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression in 26.05: Serious visual corruption in multiple apps (Intel Sandy Bridge integrated GPU)
Date: Wed, 17 Jun 2026 15:02:54 +0000
Message-ID: <528561.c4731964982@nixpkgs.nixlore.dev>
In-Reply-To: <528561@nixpkgs.nixlore.dev>
References: <528561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528561#issuecomment-4731964982
X-GitHub-Login: Phantomwise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you switch to the most recent generation that does not have the problem, and compare its mesa version with the one after your update? It'd help identify if the same upgrade caused your problem than ours. If so, maybe the fix they released was incomplete, and it could be worth reporting upstream?
