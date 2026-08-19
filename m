From: "parthiv-krishna" <parthiv-krishna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homepage-dashboard: 1.13.2 -> 2.0.0
Date: Wed, 19 Aug 2026 02:13:19 +0000
Message-ID: <553596.c5336677706@nixpkgs.nixlore.dev>
In-Reply-To: <553596@nixpkgs.nixlore.dev>
References: <553596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553596#issuecomment-5336677706
X-GitHub-Login: parthiv-krishna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the major features in 2.0.0 are an MCP

With no changes to the package, the MCP can be set up, but `HOMEPAGE_MCP_ALLOW_WRITE=true` will not work as the configuration is readonly via nix store. I think that is fair given that we want declarative config.
