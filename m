From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages.fetchNupkg: use patchcil in avalonia.x11 override and add more libs
Date: Sun, 22 Mar 2026 17:02:43 +0000
Message-ID: <500511.c4106599736@nixpkgs.nixlore.dev>
In-Reply-To: <500511@nixpkgs.nixlore.dev>
References: <500511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500511#issuecomment-4106599736
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was thinking about this and it's probably overkill to keep this unconditionally.  It shouldn't be too hard to do a basic check of all these apps and add it to the ones that need it.

Couldn't we instead run patchcil on the final app derivation instead of in overrides? I somehow feel like this might be another dependency with DllImports (although it could also be one doing `NativeLibrary` shenanigans)
