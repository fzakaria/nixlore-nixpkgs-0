From: "HeroBrine1st" <HeroBrine1st@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.idea-oss: Generic icon for running app
Date: Thu, 21 May 2026 12:57:10 +0000
Message-ID: <513296.c4508469181@nixpkgs.nixlore.dev>
In-Reply-To: <513296@nixpkgs.nixlore.dev>
References: <513296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513296#issuecomment-4508469181
X-GitHub-Login: HeroBrine1st
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this fix will introduce more problems if included in nixpkgs. There will be a conflict if you install both IDEAs. Needs a proper fix in source code, which I failed to patch earlier

https://github.com/NixOS/nixpkgs/blob/d233902339c02a9c334e7e593de68855ad26c4cb/pkgs/applications/editors/jetbrains/ides/idea-oss.nix#L49

https://github.com/NixOS/nixpkgs/blob/d233902339c02a9c334e7e593de68855ad26c4cb/pkgs/applications/editors/jetbrains/ides/idea.nix#L41
