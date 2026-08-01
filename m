From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supersonic: 0.21.1 -> 0.22.0
Date: Sat, 01 Aug 2026 15:24:37 +0000
Message-ID: <547295.c5152064873@nixpkgs.nixlore.dev>
In-Reply-To: <547295@nixpkgs.nixlore.dev>
References: <547295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547295#issuecomment-5152064873
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> > ❌ Pull Request could not be merged (#305350)
> 
> Ah, bah right.

Yep, we're all commit-less plebs here.

> If I'm on 26.05 I expect to run flake/channel update, rebuild and move on. If I have supersonic-wayland in my config suddenly I have to make changes. Maybe I'm chasing another bugfix and now you're throwing another thing in my way. I've seen people merge changes like that mid-release and it always annoys the hell out of me. We have a 6 month cycle. If someone is that impatient they can install individual package from unstable.

What about just aliasing `supersonic-wayland` to `supersonic` instead of `throw`ing, and keeping the update?
