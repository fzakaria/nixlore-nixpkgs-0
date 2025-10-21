From: "ShiroDN" <ShiroDN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: fix containerd-shim process matching in killall script
Date: Tue, 21 Oct 2025 08:23:06 +0000
Message-ID: <453612.c3425377123@nixpkgs.nixlore.dev>
In-Reply-To: <453612@nixpkgs.nixlore.dev>
References: <453612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453612#issuecomment-3425377123
X-GitHub-Login: ShiroDN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, you’re right about that culprit commit from upstream: https://github.com/k3s-io/k3s/commit/649678bd89695bc3605a360bbe3f9557447d19f2. I think I was a bit frustrated with the substituteInPlace function because I was unable to do the substitution in one step like with sed, and I somehow fixated on your commit. Sorry about that, and thanks for the review. :)
