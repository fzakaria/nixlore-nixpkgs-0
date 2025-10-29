From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option: fails when flake.nix is not at the root of a local git repo
Date: Wed, 29 Oct 2025 03:50:50 +0000
Message-ID: <436214.c3459509573@nixpkgs.nixlore.dev>
In-Reply-To: <436214@nixpkgs.nixlore.dev>
References: <436214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436214#issuecomment-3459509573
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In any case, do you agree that it would make sense for `nixos-rebuild` and `nixos-option` to behave the same with regard to canonicalizing flake paths?

`nixos-rebuild` tries to be _too_ smart compared to everything else. It's confusing and inconsistent, but removing that functionality will frustrate way more users at this point. I don't believe `nixos-option` should copy that, though.
