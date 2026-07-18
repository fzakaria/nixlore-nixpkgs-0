From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.15.0 -> 8.18.0
Date: Sat, 18 Jul 2026 14:30:47 +0000
Message-ID: <538739.c5011627779@nixpkgs.nixlore.dev>
In-Reply-To: <538739@nixpkgs.nixlore.dev>
References: <538739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538739#issuecomment-5011627779
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I took a while to review, I couldn't get nodejs to build on staging, nor with just those two PRs applied.

However, I do see that both of those PRs are merged to staging-next, and this PR doesn't cause mass rebuilds, **could we PR this to staging-next instead** to get it to master sooner (since the current build has already expired)? I've cherry-picked this current PR on top of staging-next and confirmed it does build - see branch https://github.com/feel-co/fp/tree/signal-staging-next

https://github.com/user-attachments/assets/53eee1e3-1122-4538-9e82-1ab209d76373
