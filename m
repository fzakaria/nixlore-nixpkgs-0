From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pendulum: fix build for structuredAttrs
Date: Mon, 22 Dec 2025 18:41:32 +0000
Message-ID: <473380.c3683555072@nixpkgs.nixlore.dev>
In-Reply-To: <473380@nixpkgs.nixlore.dev>
References: <473380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473380#issuecomment-3683555072
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm surprised it's supposed to be so few rebuilds :thinking: 

It's in check deps for mashumaro, which has ~80 rev deps, and I expected at least a home-assistant rebuild.
