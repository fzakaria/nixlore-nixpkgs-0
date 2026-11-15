From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad: allow selecting Python packages
Date: Sun, 15 Nov 2026 15:54:14 +0000
Message-ID: <588637.c6897189880@nixpkgs.nixlore.dev>
In-Reply-To: <588637@nixpkgs.nixlore.dev>
References: <588637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588637#issuecomment-6897189880
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *believe* this is already possible via `freecad.customize { modules = [ python3Packages.numpy ]; }` or such, but that part of the freecad drv is a little messy and older than me maintaining it
