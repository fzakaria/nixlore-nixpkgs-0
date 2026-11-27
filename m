From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/run0: persistentAuth does not seem to work
Date: Fri, 27 Nov 2026 18:30:11 +0000
Message-ID: <594271.c7225553815@nixpkgs.nixlore.dev>
In-Reply-To: <594271@nixpkgs.nixlore.dev>
References: <594271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594271#issuecomment-7225553815
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`run0 true; sleep 1; run0 true` doesn't seem to work here either actually :( neither does running it in two seperate commands

and the tack inputs shoudl work fine i think the only problematic one would be the ssh ones

i have some patches on some of them too, you can remove them as none of them should affect the issue at hand
