From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages.fetchNupkg: use patchcil in avalonia.x11 override and add more libs
Date: Fri, 20 Mar 2026 01:14:53 +0000
Message-ID: <500511.c4094716893@nixpkgs.nixlore.dev>
In-Reply-To: <500511@nixpkgs.nixlore.dev>
References: <500511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500511#issuecomment-4094716893
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At least one of them (don't remember which one), did crash at runtime because some native library needed libx11, which is no longer in LD_LIBRARY_PATH. So yeah, all of them should be checked one by one I guess.

So presumably it needed libx11 for some reason other than Avalonia.X11.  Perhaps we should just keep the `prependToVar dotnetRuntimeDeps` for now in addition to patching the assemblies?
