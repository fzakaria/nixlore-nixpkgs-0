From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-vmr: correct the broken platform entry
Date: Mon, 17 Nov 2025 04:47:01 +0000
Message-ID: <462215.c3539937035@nixpkgs.nixlore.dev>
In-Reply-To: <462215@nixpkgs.nixlore.dev>
References: <462215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462215#issuecomment-3539937035
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to only mark is as broken when host is `aarch64-darwin` and target is `x86_64-darwin`? I am on the latter, and natively it _should_ build just fine.

Unfortunately it's not a cross-compile, so the host is still x86_64-darwin.

I'm going to try to build it again on an aarch64 system and see if I still hit any problems.  It's been a while.

Do you need the source-built dotnet?  It should fall back to the binary one on x86_64-darwin as long as you use the abstract packages like dotnet-sdk_8, dotnetCorePackages.sdk_8_0, etc.
