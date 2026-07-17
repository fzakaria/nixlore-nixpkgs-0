From: "CameronCandau" <CameronCandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Fri, 17 Jul 2026 06:41:12 +0000
Message-ID: <530138.c4999784192@nixpkgs.nixlore.dev>
In-Reply-To: <530138@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#issuecomment-4999784192
X-GitHub-Login: CameronCandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yunusey 
> not sure if this could have anything to do with the removed tags, but I have encountered two hash mismatches when I tried to build (one for node-modules and one for the actual package).

Yes, it looks like the src rev I used in my previous commit (f24961619f849271a013926609b4a889bb57a877) no longer exists in the sdk repo. :thinking: 

incubating is new since the last time I looked at this; adding it in configurePhase fixes the build for me as well!

I see upstream has moved on again since your comment: 361ac0d92c1868ecb0804faa59e5bad3661fe349 (tag: cli/v0.5.0). I'm updating to this rev and refreshing hashes.

Thanks for your suggestions and checking back in!
