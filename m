From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocamlify: 0.0.2 -> 0.1.0
Date: Fri, 26 Sep 2025 12:18:51 +0000
Message-ID: <446289.c3338413993@nixpkgs.nixlore.dev>
In-Reply-To: <446289@nixpkgs.nixlore.dev>
References: <446289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446289#issuecomment-3338413993
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested on aarch64-darwin: can build on 4.10 4.12, and 4.14, broken on 4.11 (ocaml itself failed to compile). didn't check other versions

tested on x86_64-linux: can build on 4.02, 4.11, 4.14. didn't check other versions

i'll just remove the version constraint
