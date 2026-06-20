From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs_26
Date: Sat, 20 Jun 2026 21:05:45 +0000
Message-ID: <533619.c4759986628@nixpkgs.nixlore.dev>
In-Reply-To: <533619@nixpkgs.nixlore.dev>
References: <533619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533619#issuecomment-4759986628
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe the issue report triggered the hydra retry?

No, there's no such integration.

The actual failure is from here, with various errors per machine: https://hydra.nixos.org/build/331682484


Wonder if it's an OOM issue or something?
