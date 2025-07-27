From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: KVMD
Date: Sun, 27 Jul 2025 22:44:05 +0000
Message-ID: <428203.c3124770163@nixpkgs.nixlore.dev>
In-Reply-To: <428203@nixpkgs.nixlore.dev>
References: <428203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428203#issuecomment-3124770163
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MatthewCroughan 

Yeah, that sucks, but it's not surprising. Seems like people tend to just stick to one solution they know, and kinda... stop optimizing? It's a weird mindset. Like, in my perspective, the product would be substantially _more_ valuable if it had first-class Nix support, because in the hypothetical upstream Nix-KVMD universe, the way the images are built is actually sustainable for third-party updates and modifications -- the deps and patches and FS build proc is now all effectively self-documenting. Truthfully, I personally was interested in running my own Nix stack _on top of their hardware_, as a customer. But they already have Arch Linux, and it's 'good enough', so we're left to do stuff ourselves. :/

I'd be open to collaborating! My homelab's node count has nearly doubled in the past year, and whenever a boot FS craps out it can get... pretty hectic. :P

Should probably move discussion out of issue tracker. Matrix, another open protocol? I'm also, begrudgingly, on Discord!
