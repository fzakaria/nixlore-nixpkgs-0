From: "Ink-Sakura" <Ink-Sakura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender: crashes after connecting denoising albedo to the oidn node with the accurate prefilter
Date: Sat, 22 Aug 2026 08:05:48 +0000
Message-ID: <508283.c5379167975@nixpkgs.nixlore.dev>
In-Reply-To: <508283@nixpkgs.nixlore.dev>
References: <508283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508283#issuecomment-5379167975
X-GitHub-Login: Ink-Sakura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've recently been looking into this issue again. ChatGPT found a section in the official oneTBB documentation that also mentions this issue, saying it is related to Linux(https://uxlfoundation.github.io/oneTBB/main/intro/limitations.html (at the bottom)). Since the docs say so, probably it's a reasonable solution in this case...? Maybe we can add this variable into the pkg's def...?
