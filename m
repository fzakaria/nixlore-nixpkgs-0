From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.frama-c-lannotate: init at 0.2.4
Date: Thu, 04 Dec 2025 20:46:42 +0000
Message-ID: <467858.c3614261180@nixpkgs.nixlore.dev>
In-Reply-To: <467858@nixpkgs.nixlore.dev>
References: <467858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467858#issuecomment-3614261180
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, this is something I noticed while making the package. The thing is that the CI is using a custom nix "package" for `frama-c` which clearly differs from the `framac` packaged in Nix. I think that explains why it works in your CI but not in nixpkgs.
