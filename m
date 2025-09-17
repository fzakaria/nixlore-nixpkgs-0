From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnetCorePackages.dotnet_10.vmr
Date: Wed, 17 Sep 2025 19:24:26 +0000
Message-ID: <431811.c3304284713@nixpkgs.nixlore.dev>
In-Reply-To: <431811@nixpkgs.nixlore.dev>
References: <431811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431811#issuecomment-3304284713
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@smol-cat was that done with `strace` without `-f`?  It looks like a single-process trace, so it's not tracing the actual process that crashed.
