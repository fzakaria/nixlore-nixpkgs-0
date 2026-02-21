From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tytanic: improve package file structure and add maintainers
Date: Sat, 21 Feb 2026 14:47:17 +0000
Message-ID: <485667.c3938899926@nixpkgs.nixlore.dev>
In-Reply-To: <485667@nixpkgs.nixlore.dev>
References: <485667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485667#issuecomment-3938899926
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because of all this, I want to have at least v0.2.2 and v0.3.3 cached, so that anyone can just use them without building, etc. I will open a new WIP PR after this one is merged, and wait until this version is available in `nixos-unstable`.

Keep in mind that, once that second PR (for updating the version, I assume) is merged, tytanic 0.2.2 won't be built by Hydra anymore (and therefore also not cached for later nixpkgs revisions) as soon as anything about its dependencies changes. And we usually only keep multiple versions of the same package around if absolutely necessary.

Also, I don't know about version compatibility between tytanic and typst, but does tytanic even support the typst version currently packaged in nixpkgs (0.14.2)? The tytanic 0.3.0 release notes say they "Updated Typst to 0.14.0".
