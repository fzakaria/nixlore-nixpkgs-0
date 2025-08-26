From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3*Packages.cfn-lint
Date: Tue, 26 Aug 2025 06:01:22 +0000
Message-ID: <432354.c3222735492@nixpkgs.nixlore.dev>
In-Reply-To: <432354@nixpkgs.nixlore.dev>
References: <432354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432354#issuecomment-3222735492
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That particular build originally happened on 2025-07-29 on Hydra, so as the log hints, exactly the same build starts to fail after 2025-07-31 😢

So now on a mass rebuild, Hydra runs into the issue as well: https://hydra.nixos.org/build/305388763
