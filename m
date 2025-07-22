From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason-react-ppx: 0.15.0 -> 0.16.0
Date: Tue, 22 Jul 2025 14:02:29 +0000
Message-ID: <427448.c3102885315@nixpkgs.nixlore.dev>
In-Reply-To: <427448@nixpkgs.nixlore.dev>
References: <427448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427448#issuecomment-3102885315
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ulrikstrid Apparently the upgrade bot only updated the hash in `reason-react/ppx.nix` but not `reason-react/default.nix`, which is kind-of unterstandable as `default.nix` inherits the version variable from `ppx.nix`.

What is the recommended way to fix this?
