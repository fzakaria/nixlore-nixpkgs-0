From: "sdaqo" <sdaqo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: proton fails to start
Date: Tue, 09 Dec 2025 20:24:37 +0000
Message-ID: <468504.c3634127148@nixpkgs.nixlore.dev>
In-Reply-To: <468504@nixpkgs.nixlore.dev>
References: <468504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468504#issuecomment-3634127148
X-GitHub-Login: sdaqo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My proton also just refuses to work with anything, I feel like some steam client update bricked my steam installation because rolling back to 25.05 or deleting my .local/share/Steam just does not do anything. I have tested on two device both running amdgpu but did not have any luck. Maybe the fhs does not play well with the new steam client?  

Edit: the flatpak steam seems to work flawlessly, maybe try that. My suspicion is that the fhsenv wrapper is missing some dependency or that something is just wrong, idk. The steam client also seems "smooth" again, since the (probably) steam client update, the native version's ui would freeze and all the time, not happening on flatpak.
