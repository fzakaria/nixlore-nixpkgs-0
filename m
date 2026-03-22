From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages.fetchNupkg: use patchcil in avalonia.x11 override and add more libs
Date: Sun, 22 Mar 2026 16:41:53 +0000
Message-ID: <500511.c4106568356@nixpkgs.nixlore.dev>
In-Reply-To: <500511@nixpkgs.nixlore.dev>
References: <500511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500511#issuecomment-4106568356
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we should just keep the prependToVar dotnetRuntimeDeps for now in addition to patching the assemblies?

I was thinking about this and it's probably overkill to keep this unconditionally.  It shouldn't be too hard to do a basic check of all these apps and add it to the ones that need it.
