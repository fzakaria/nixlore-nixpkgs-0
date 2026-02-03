From: "rmusaev99" <rmusaev99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nixos-rebuild: Something keeps setting PermitRootLogin to "no" when building image for DO
Date: Tue, 03 Feb 2026 16:47:25 +0000
Message-ID: <486460.c3842439301@nixpkgs.nixlore.dev>
In-Reply-To: <486460@nixpkgs.nixlore.dev>
References: <486460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486460#issuecomment-3842439301
X-GitHub-Login: rmusaev99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I figured out the issue - I was publishing my image to the same url and giving it to Digital Ocean.
Turns out they cached it 3 days ago when I first deployed and none of my updates got to the DO, it was re-deploying the same exact image over and over. 
So you have to publish new images to new url every time to make sure they don't cache it.
Thank you @SigmaSquadron , your advice helped me to figure out that my sever wasn't up-to-date
