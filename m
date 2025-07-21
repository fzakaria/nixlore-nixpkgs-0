From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/stalwart: split config into separate file
Date: Mon, 21 Jul 2025 10:34:54 +0000
Message-ID: <427050.c3096114542@nixpkgs.nixlore.dev>
In-Reply-To: <427050@nixpkgs.nixlore.dev>
References: <427050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427050#issuecomment-3096114542
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the plan to upstream this whole idea of tested example configs?

Yes, but it still needs to mature. (There are many more moving parts involved to make this work for users.) In NGIpkgs we also have the crimes of hard-coded credentials, but this is a different problem to solve and we'll solve it when we're there. Right now we just plaster it with comments to not do it in production.

 > We could merge this as a step towards that, but it's not a solution yet.
 
 Yes, this is merely a step, and this here is primarily so we can display the example without duplicating maintenance effort.
