From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: fails to launch
Date: Sat, 23 May 2026 17:58:36 +0000
Message-ID: <523427.c4526138321@nixpkgs.nixlore.dev>
In-Reply-To: <523427@nixpkgs.nixlore.dev>
References: <523427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523427#issuecomment-4526138321
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to check out, indeed.

Idk how to test it nor what should be PRed to fix it

Also, the build didn't fail, it was runtime only;
Not sure if a unit test could be added so that packages using a similar configuration :

https://github.com/NixOS/nixpkgs/blob/f83fc3c307e74bc5fd5adb7eb6b8b13ffd2a36e1/nixos/modules/programs/steam.nix#L221-L229

Would be caught at evaluation
