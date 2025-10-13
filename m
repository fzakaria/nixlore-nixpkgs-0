From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add sslEcdhCurve option
Date: Mon, 13 Oct 2025 18:01:49 +0000
Message-ID: <436027.c3398540745@nixpkgs.nixlore.dev>
In-Reply-To: <436027@nixpkgs.nixlore.dev>
References: <436027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436027#issuecomment-3398540745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm divided between this approach and changing the default value of `sshEcdhCurve` based on `recommendedTlsSettings`, but I think it's more or less the same, so this should be fine.

I think that is a very good idea and we should do that if we are even going to go that route. I am unsure if it is worth the complexity.
