From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `readOnlyPkgs` Fails Due to lib.mkIf Definition in `hardware/facter/system.nix`
Date: Thu, 23 Oct 2025 13:41:11 +0000
Message-ID: <454884.c3437080767@nixpkgs.nixlore.dev>
In-Reply-To: <454884@nixpkgs.nixlore.dev>
References: <454884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454884#issuecomment-3437080767
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean anything in NixOS that uses `nixpkgs.*` will break when using `readOnlyPkgs`. That doesn't sound like a bug.
