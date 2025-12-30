From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: certificate-ripper
Date: Tue, 30 Dec 2025 16:33:13 +0000
Message-ID: <475225.c3699885663@nixpkgs.nixlore.dev>
In-Reply-To: <475225@nixpkgs.nixlore.dev>
References: <475225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475225#issuecomment-3699885663
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's necessary to say `--substituters ""` after GCing all paths involved to see the failure. Any chance you could try pruning and building with --substituters ""?
> 
> > ripper.src.src
> 
> Youch, that is confusing. Is this a common paradigm for java packages in nixpkgs?

Nope, there are not many graalvm based things in nixpkgs.

> I think this could also be reproduced with `nix-build -A certificate-ripper.src.fetchedMavenDeps --check`

Can't reproduce it...

Probably because I'm not using these ports, but you might be:
https://github.com/Hakky54/certificate-ripper/blob/54e676eb4b693b77df08e7ef793d21b0e1644027/src/test/java/nl/altindag/crip/command/TestServer.java#L38-L57
