From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sing-box: support naive outbound
Date: Fri, 24 Jul 2026 22:05:00 +0000
Message-ID: <495515.c5074868927@nixpkgs.nixlore.dev>
In-Reply-To: <495515@nixpkgs.nixlore.dev>
References: <495515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495515#issuecomment-5074868927
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the few years I've been using NixOS and nixpkgs, I keep running into this same problem with getting packages merged. I honestly don't understand what exactly we're waiting for -- some kind of global consensus? Is sing-box safe or not? Or maybe some tests or improvements are required?

LeSuisse simply voiced his concerns about potential vulnerabilities, which is fair enough, but why does that make it a blocker? There are hundreds of potentially vulnerable programs in nixpkgs with questionable maintenance cycles, far worse than sing-box. Besides, sing-box is a niche leaf package, it's not like we're changing stdenv here.

Why not just merge it and see how it works out? If problems come up, we can always mark the package as insecure or take some other action. What's the point of getting lost in these endless "what if"s and waiting for a miracle? Improvements always happen along the way, but they need real-world usage feedback to happen at all.
