From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.httpie: correctly set mainProgram
Date: Wed, 08 Oct 2025 19:52:15 +0000
Message-ID: <450037.c3383008681@nixpkgs.nixlore.dev>
In-Reply-To: <450037@nixpkgs.nixlore.dev>
References: <450037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450037#issuecomment-3383008681
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does it make sense to default to `https` over `http` since the diff is a secure default scheme?

I prefer that we stay with `http`, since there are reasonable uses for non-https connections (local services), and well-behaved services that support TLS should redirect anyway, and anyway this is the package default and generally least surprising, and only less secure when dealing with arguably misconfigured services.
