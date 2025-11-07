From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs on/for ppc64
Date: Fri, 07 Nov 2025 19:11:22 +0000
Message-ID: <458983.c3504384719@nixpkgs.nixlore.dev>
In-Reply-To: <458983@nixpkgs.nixlore.dev>
References: <458983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458983#issuecomment-3504384719
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the next place to escalate this to, yeah. The crash is in a tool from the vendored V8, so maybe a V8 issue really.

Building `nodejs_24` on the machine now, to check if this will "fix itself" when `nodejs` gets bumped to that. And checking via cross if ppc64le is affected as well (though I doubt it is).
