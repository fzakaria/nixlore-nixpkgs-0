From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ida-free on OpenSUSE 15.5
Date: Mon, 28 Jul 2025 13:58:23 +0000
Message-ID: <428958.c3127370385@nixpkgs.nixlore.dev>
In-Reply-To: <428958@nixpkgs.nixlore.dev>
References: <428958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428958#issuecomment-3127370385
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are too many stdenv packages (for example the gcc15Stdenv), however all of them don't have any mainteners. Could you give me some hints?

Sorry! It's quite annoying to trace it back, as I just found out.. :D 
I'd tag the people listed [here](https://github.com/NixOS/nixpkgs/blob/8f2561f533db835ac6ae97830b959b6deb5fe048/maintainers/team-list.nix#L460) in the report. And don't forget to make the coredump available. :)
