From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-maven-package: unable to find valid certification path
Date: Sat, 23 Aug 2025 16:29:54 +0000
Message-ID: <435467.c3217155885@nixpkgs.nixlore.dev>
In-Reply-To: <435467@nixpkgs.nixlore.dev>
References: <435467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435467#issuecomment-3217155885
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think you're right, wonder why nixos/nix docker sets it, it's not needed.

> call to this perl code

Which code?  generate-cacerts.pl?  I'll dig up the syntax for it and see if I can bodge it in when I'm back at on Monday 😄 

Hopefully generate-cacerts.pl will be able to handle the original custom CA cert scenario too.
