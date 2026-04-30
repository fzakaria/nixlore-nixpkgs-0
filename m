From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-lsp: init at 262.4739.0
Date: Thu, 30 Apr 2026 09:36:09 +0000
Message-ID: <514623.c4351333225@nixpkgs.nixlore.dev>
In-Reply-To: <514623@nixpkgs.nixlore.dev>
References: <514623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514623#issuecomment-4351333225
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to learn how to better make packages for nixpkgs, so I'm happy to make those changes myself!

> Just non-blocking changes like using lib.platforms.darwin instead of defining the darwin machines.

I see in the sources that `lib.platforms.darwin` is indeed exactly the same as mentioning the 2 arch doubles, but there are too many variants for linux, so the 2 linux ones would still need to be manually specified, right?

> Removing the unneeded IMO assertions and making all the inputs required

I initially had that, but didn't really understood how it worked, like why does darwin-specific things 'exist' and non-null when building on linux?

> Adding a throw for unsupported platform to archiveHash and archiveFile.

added!

Do you want to be added in the list of maintainers?
