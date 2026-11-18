From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.rider: wrong `dotnet-sdk` version is linked to be used as the `Rider.Backend` runtime
Date: Wed, 18 Nov 2026 07:23:06 +0000
Message-ID: <489048.c6971962371@nixpkgs.nixlore.dev>
In-Reply-To: <489048@nixpkgs.nixlore.dev>
References: <489048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489048#issuecomment-6971962371
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just learned that this issue exists, is this by chance related to the IDE seemingly entirely locking up on any refactor operation (eg. renaming a class or changing namespaces)?

Related question w.r.t. resolving the issue: how sensitive is the ReSharper host to dotnet version changes? Would it be safe to assume any version within that major release is fine (eg. .NET 10)?

I do understand that running from non-bundled .NET isn't particularly officially sanctioned, just trying to figure out what the best way forwards here is, given we *have* at least a package for maintained .NET major releases, and sticking to pre-packaged .NET runtimes/SDKs in nixpkgs would be favorable, compared to patching all of the binaries in the included SDK to link and run against a Nix-based system.
