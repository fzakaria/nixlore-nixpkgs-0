From: "keegancsmith" <keegancsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amp-cli: fix build on darwin
Date: Mon, 25 May 2026 13:23:45 +0000
Message-ID: <523458.c4534609961@nixpkgs.nixlore.dev>
In-Reply-To: <523458@nixpkgs.nixlore.dev>
References: <523458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523458#issuecomment-4534609961
X-GitHub-Login: keegancsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t think hydra builds closed source/unfree packages. If you 
> never tested your previous PR on darwin, nothing else tested it 
> either.

I did test on darwin. Both before and after your change it worked 
for me. But your change makes sense, in the logs I now see the 
patching happens before the tests which makes a lot more sense.
 
> No, I get that, I mean why does bun use this custom postPhase 
> instead of postInstall.

Yeah no idea, good point.
