From: "EclStas" <EclStas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.chipsec: 1.13.17 -> 1.13.19
Date: Thu, 08 Jan 2026 16:50:49 +0000
Message-ID: <469502.c3724754858@nixpkgs.nixlore.dev>
In-Reply-To: <469502@nixpkgs.nixlore.dev>
References: <469502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469502#issuecomment-3724754858
X-GitHub-Login: EclStas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @eljamm , you've been super helpful to me with chipsec in the past, and while I don't want to take advantage of that I don't know who else to ask, as the current maintainers for this project don't seem very active :) . 

Looks like this `nixpkgs-review` failed just because `linux_5_10` itself was failing to build. I don't know if the correct workflow to verify that/get this merged should be to make a new PR and rebase it (I'm assuming I can't push to r-ryantm's branch directly)?
