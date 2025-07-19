From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burpsuite: 2025.6.2 -> 2025.7
Date: Sat, 19 Jul 2025 21:45:55 +0000
Message-ID: <426751.c3092588320@nixpkgs.nixlore.dev>
In-Reply-To: <426751@nixpkgs.nixlore.dev>
References: <426751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426751#issuecomment-3092588320
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this change locally on x86_64-linux. Actually, I installed Burp before pulling this change: it warns me that it's an old version on start.

Then I tested with this change: rebuilt, run it, and I see the new version -- 2025.7.

My experience with Burp is somewhat limited, but I was able to set it up as an Interceptor, I'm able to inspect traffic coming from Librewolf. I tested editing a request in flight, and it seems to be working. LGTM.

**nixpkgs-review does not seem to tag this as a rebuild and I'm not sure why either**
