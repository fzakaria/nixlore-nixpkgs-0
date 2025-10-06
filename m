From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnetCorePackages.dotnet_10.vmr
Date: Mon, 06 Oct 2025 13:51:35 +0000
Message-ID: <431811.c3371779393@nixpkgs.nixlore.dev>
In-Reply-To: <431811@nixpkgs.nixlore.dev>
References: <431811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431811#issuecomment-3371779393
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a temporary fix, people affected by this issue can replace the source-build SDK with the binary one, right @corngood? (e.g.: replacing `dotnet-sdk_10` with `dotnetCorePackages.sdk_10_0-bin`)
