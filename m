From: "tomaisthorpe" <tomaisthorpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaak: 2025.6.1 -> 2026.8.1
Date: Wed, 02 Sep 2026 22:21:30 +0000
Message-ID: <548416.c5517245772@nixpkgs.nixlore.dev>
In-Reply-To: <548416@nixpkgs.nixlore.dev>
References: <548416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548416#issuecomment-5517245772
X-GitHub-Login: tomaisthorpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShowhyT , updated to `2026.7.1`. 

The package-lock.json patch had to come back, looks to have been broken again by this commit:
https://github.com/mountain-loop/yaak/commit/78954e10c88dffa57d44d17a2736c2f9c1780e58#diff-053150b640a7ce75eff69d1a22cae7f0f94ad64ce9a855db544dda0929316519

I _think_ I've fixed the darwin issue too. My understanding is that sysproxy doesn't work in the nix build sandbox? So, I've disabled the update check which seems to need that.
