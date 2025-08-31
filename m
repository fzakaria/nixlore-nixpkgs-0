From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] vimPlugins: strictly enforce only overrides in `overrides.nix`
Date: Sun, 31 Aug 2025 14:00:59 +0000
Message-ID: <438906.c3240166428@nixpkgs.nixlore.dev>
In-Reply-To: <438906@nixpkgs.nixlore.dev>
References: <438906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438906#issuecomment-3240166428
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should find a way to at least eval them, but possibly even pass them to nixpkgs-review to build. They should not count as rebuilds though. Does that make sense?
