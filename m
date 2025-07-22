From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason-react-ppx: 0.15.0 -> 0.16.0
Date: Tue, 22 Jul 2025 14:05:05 +0000
Message-ID: <427448.c3102898720@nixpkgs.nixlore.dev>
In-Reply-To: <427448@nixpkgs.nixlore.dev>
References: <427448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427448#issuecomment-3102898720
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ulrikstrid Apparently the upgrade bot only updated the hash in `reason-react/ppx.nix` but not `reason-react/default.nix`, which is kind-of unterstandable as `default.nix` inherits the version variable from `ppx.nix`.
> 
> What is the recommended way to fix this?

I don't have my computer handy for the next couple of weeks. But if `reason-react` inherits `src`, `version` etc from `reason-react-ppx` it should be updated automatically when this is bumper.
