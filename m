From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Thu, 18 Dec 2025 22:58:30 +0000
Message-ID: <470774.c3672614928@nixpkgs.nixlore.dev>
In-Reply-To: <470774@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#issuecomment-3672614928
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MattSturgeon Can you try again? Might have been a temporary issue on Jetbrain's end. The URLs in your build logs (e. g. https://cache-redirector.jetbrains.com/packages.jetbrains.team/maven/p/grazi/grazie-platform-public/ai/grazie/utils/utils-ktor-jvm/0.8.74/utils-ktor-jvm-0.8.74.jar) are working and I can build everything just fine.

I think that service is just a mirror for maven repos and some other pages, we could probably just add the non-mirrored URLs as well, but that'd require some more changes here. Currently fallback URLs are not used. I'll write that down as another future improvement to do.

For example for the above URL https://packages.jetbrains.team/maven/p/grazi/grazie-platform-public/ai/grazie/utils/utils-ktor-jvm/0.8.74/utils-ktor-jvm-0.8.74.jar works just fine as well.

There were [some URLs](https://github.com/NixOS/nixpkgs/pull/470774/changes#diff-7cc785305b2622c6737fee972f6502ef9ae8ef80fb756c48afd72c6710abe17aL201-R184) I noticed changed location and I replaced them with the new one used. But those would actually probably also work via the cache redirector... I don't know much about it's purpose - or anything really.
