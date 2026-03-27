From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idris2Packages: consider using rapid codegen
Date: Fri, 27 Mar 2026 15:38:20 +0000
Message-ID: <503923.c4143488741@nixpkgs.nixlore.dev>
In-Reply-To: <503923@nixpkgs.nixlore.dev>
References: <503923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503923#issuecomment-4143488741
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I echo the sentiment that switching to a third party backend is not a good move here from a maintenance perspective. More generally speaking, I don't think nixpkgs should mix and match things as opposed to providing a package that is faithful to the upstream project's design and configuration, at least not as a default.

An overlay may be a good way for you to swap the nixpkgs Idris2 compiler out for the one you'd like to have based on rapid -- if you wanted to discuss how to get rapid building as a derivation in order to accomplish that I would be open to looking into issues you uncovered in doing so. At least in theory I could see it being nice if the nixpkgs Idris2 derivation made it easier to build third party backends if doing so did not detract from maintaining the nixpkgs Idris2 compiler itself.
