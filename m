From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Factor out the NixOS `meta.maintainers` module
Date: Sun, 10 Aug 2025 12:13:07 +0000
Message-ID: <431450.c3172585285@nixpkgs.nixlore.dev>
In-Reply-To: <431450@nixpkgs.nixlore.dev>
References: <431450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431450#issuecomment-3172585285
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe not material for this PR, but something to consider: Is `modules/` part of NixOS or not? It sounds like it is more generic than that. As such, any documentation about it, should probably not be in the NixOS manual, but in the Nixpkgs manual instead? I guess the same applies to Modular Services in general (?).
