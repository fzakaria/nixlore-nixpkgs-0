From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] msbuild-structured-log-viewer: miscellaneous updates
Date: Mon, 16 Mar 2026 16:42:12 +0000
Message-ID: <500060.c4069066005@nixpkgs.nixlore.dev>
In-Reply-To: <500060@nixpkgs.nixlore.dev>
References: <500060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500060#issuecomment-4069066005
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Couldn't we patch the avalonia packages themselves in overrides.nix?

Maybe? Not sure whether `autoPatchcilHook` would work like that though.

> I'm not sure what's going wrong with the current solution using `dotnetRuntimeDeps`.

It doesn't specify all the "optional" dependencies, in case of this package, it kinda works, but random stuff like right click menu is broken.
