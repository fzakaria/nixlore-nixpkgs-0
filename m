From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xla: add aarch64-darwin support
Date: Sat, 28 Feb 2026 08:30:11 +0000
Message-ID: <492814.c3976671547@nixpkgs.nixlore.dev>
In-Reply-To: <492814@nixpkgs.nixlore.dev>
References: <492814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492814#issuecomment-3976671547
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait, I realize what happened. The failure is from `nixpkgs-review` which had run the darwin build on a remote darwin builder.
When I extracted the xla deps as per your command, I naively did it on my linux system. Sorry for the confusion.

Here is the result from an actual mac:
https://filesender.renater.fr/?s=download&token=977da611-5dee-49a7-8eee-09125d59692b
