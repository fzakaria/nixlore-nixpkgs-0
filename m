From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tiny-cuda-nn: 1.6 -> 2.0
Date: Fri, 07 Nov 2025 17:29:25 +0000
Message-ID: <456594.c3503815250@nixpkgs.nixlore.dev>
In-Reply-To: <456594@nixpkgs.nixlore.dev>
References: <456594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456594#issuecomment-3503815250
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems reasonable as long as it builds

Turns out header files are no longer in `cudaPackages.xxxx.dev` but `cudaPackages.xxxx.include`.
Now it builds.
