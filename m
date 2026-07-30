From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freenet-core: init at 0.2.135, freenet-riverctl: init at 0.2.16
Date: Thu, 30 Jul 2026 16:42:48 +0000
Message-ID: <545671.c5133693483@nixpkgs.nixlore.dev>
In-Reply-To: <545671@nixpkgs.nixlore.dev>
References: <545671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545671#issuecomment-5133693483
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a `services.freenet -> services.hyphanet` rename would work best at a stateVersion bump, since hyphanet should be using /var/lib/hyphanet, owned by hyphanet:hyphanet, etc.
