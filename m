From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.logs: 0.9.0 -> 0.10.0
Date: Wed, 26 Nov 2025 10:20:23 +0000
Message-ID: <464710.c3580622693@nixpkgs.nixlore.dev>
In-Reply-To: <464710@nixpkgs.nixlore.dev>
References: <464710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464710#issuecomment-3580622693
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm a bit surprised on how this is packaged but the bump lgtm

if you dont mind some additional cleanup:

`buildTopkgPackage` already have `strictDeps` set, and `topkg` is added to `buildInputs` by default (https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/ocaml/topkg.nix)

maybe switch back to sri hash instead of sha512?

cc @vbgl
