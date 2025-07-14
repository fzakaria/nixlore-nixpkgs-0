From: "Fjorge0" <Fjorge0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: rebuild fails when flake modules include path from local non-flake input
Date: Mon, 14 Jul 2025 21:24:15 +0000
Message-ID: <425171.c3071035110@nixpkgs.nixlore.dev>
In-Reply-To: <425171@nixpkgs.nixlore.dev>
References: <425171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425171#issuecomment-3071035110
X-GitHub-Login: Fjorge0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry it seems like the issue is different than I first described. It works properly if I change the path in the example to `"${inputs.configs}/config/nix/power.nix"`.
