From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tytanic: improve package file structure and add maintainers
Date: Sat, 21 Feb 2026 15:42:45 +0000
Message-ID: <485667.c3938978854@nixpkgs.nixlore.dev>
In-Reply-To: <485667@nixpkgs.nixlore.dev>
References: <485667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485667#issuecomment-3938978854
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can see the compatibility in https://typst-community.github.io/tytanic/reference/compat.html. Typst v0.13 was the latest version in Q3 2025, so it's not that old yet, and definitely not everyone is switching to the latest right away.

Well, Typst 0.14.2 is the version currently packaged in nixpkgs, so consumers of the current nixpkgs revision are using Typst 0.14.2 right now. So I think we should add a version of tytanic that actually supports that version of Typst, which would be 0.3.3 and not 0.2.2 according to the compatibility chart.

I understand your use case, but I'd say it's more important to keep different packages (at the _same nixpkgs revision_) at versions that are compatible with each other. Plus, building tytanic 0.2.2 doesn't even take that long.

But I'm open to hear what others are saying :)
