From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psqlodbc: enable structuredAttrs
Date: Wed, 04 Nov 2026 19:47:16 +0000
Message-ID: <583201.c6640445039@nixpkgs.nixlore.dev>
In-Reply-To: <583201@nixpkgs.nixlore.dev>
References: <583201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583201#issuecomment-6640445039
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean, we have a config option for Nixpkgs to change building with one or the other. 

And it's very expensive to build in that way and because of that I'd like to have most low-level packages switched over so there is a baseline of migrated packages that are already built by Hydra. Note that I'm only making PRs for packages with red rebuild labels - I agree that doing this indiscriminately is not very useful.

It will also be a lot easier to identify and deal with any fallout when nixpkgs does eventually switch to structured attributes by default, same as has been happening with various language ecosystems, which have gotten/are getting partially explicitly migrated before flipping the switch in the builder.
