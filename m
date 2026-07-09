From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] supertuxkart: updates for darwin and app experience
Date: Thu, 09 Jul 2026 15:10:12 +0000
Message-ID: <520901.r4664270773@nixpkgs.nixlore.dev>
In-Reply-To: <520901@nixpkgs.nixlore.dev>
References: <520901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520901#pullrequestreview-4664270773
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I'm very sorry for the late review. I had pretty much to do and forgot about this.

I tried building tinygettext and supertuxkart, but both packages failed to build (x86_64-linux):
- tinygettext: `patch: **** malformed patch at line 3: --- 1,0 ----`
- supertuxkart: `install: cannot stat 'data/supertuxkart_16.png': No such file or directory`

The install phase also spams the console with every file it installs, but I don't know, how it behaved before.

I don't have access to any darwin device, so I can't really approve or decline any changes regarding it.
Changing the platform to "all" and moving "libx11" to linux only makes sense.
Why do we suddenly need libsquish?
I don't really understand, why you changed the patch and install scripts to be honest.
And why did you change things in tinygettext? As far as I know, it's only beingvused by pingus.

I'm sorry if it sounded harsh, I'm still thankful for your contribution and help.
I just don't really understand the need of some changes and can't speak for darwin.
