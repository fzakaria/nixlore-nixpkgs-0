From: "parthiv-krishna" <parthiv-krishna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/homepage-dashboard: `ping` service property is broken
Date: Sat, 13 Sep 2025 08:15:58 +0000
Message-ID: <442569.c3287776796@nixpkgs.nixlore.dev>
In-Reply-To: <442569@nixpkgs.nixlore.dev>
References: <442569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442569#issuecomment-3287776796
X-GitHub-Login: parthiv-krishna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix for this is pretty straightforward, as it just needs `ping` to be available in the service's PATH. My solution can be found here https://github.com/parthiv-krishna/nix-config/blob/2bd27fa2a05e35cdc1db022ea454615e1d69c97a/system/common/modules/selfhosted/homepage.nix#L101-L105 (we can also just use `unixtools.ping`). 

I am putting together a PR for this, Let me know if that's ok -- this would be my first nixpkgs contribution. Thanks!
