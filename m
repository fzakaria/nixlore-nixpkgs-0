From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: pullImage of nixos/nix 2.28.5 or later fails with "not allowed to refer to other store paths"
Date: Sat, 27 Sep 2025 10:38:21 +0000
Message-ID: <445481.c3341490856@nixpkgs.nixlore.dev>
In-Reply-To: <445481@nixpkgs.nixlore.dev>
References: <445481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445481#issuecomment-3341490856
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it. Just for context, the application that got me here is a nix-built Forgejo actions runner, made with pullImage/buildImage. They require a container, and it's being used to build nix projects, so `nixos/nix` was the natural choice for base image.

If I don't see anyone jump in to say it's a terrible idea, I might try the tiny PR to make pullImage discard by default and see if that goes anywhere. Thanks again for the advice.
