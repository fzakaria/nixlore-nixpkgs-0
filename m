From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Tue, 05 Aug 2025 12:08:16 +0000
Message-ID: <430490.c3154950260@nixpkgs.nixlore.dev>
In-Reply-To: <430490@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#issuecomment-3154950260
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you add a test? Otherwise this becomes hard to maintain.

> * abstracted interface to `tmpfiles`.

Some things, like creating a directory, are better to do as a startup script iirc, because then it also works at `nixos-rebuild switch` time.
