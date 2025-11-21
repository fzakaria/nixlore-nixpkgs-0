From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: patch imports for langchain v1
Date: Fri, 21 Nov 2025 20:37:04 +0000
Message-ID: <463538.c3564520354@nixpkgs.nixlore.dev>
In-Reply-To: <463538@nixpkgs.nixlore.dev>
References: <463538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463538#issuecomment-3564520354
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went looking for a Hydra failure (so you could file as ZHF), but couldn't find one. Package builds fine on `master` and returns a cached build from Hydra: `/nix/store/vnrs2ba100i38jv41x177giyhck71rgh-open-webui-0.6.36` 
I even double checked (`nix-build -A open-webui --check`) and got the same result.

~~You should be able to close this, and #461605 is no longer true when using `nixpkgs-unstable`.~~

~~Correction: let's rename this PR as "open-webui.tests: patch imports for langchain v1" and file upstream if you can.~~
