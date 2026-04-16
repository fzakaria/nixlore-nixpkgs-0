From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-plugin-update: prefer release tags by default
Date: Thu, 16 Apr 2026 13:41:20 +0000
Message-ID: <510468.c4260509899@nixpkgs.nixlore.dev>
In-Reply-To: <510468@nixpkgs.nixlore.dev>
References: <510468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510468#issuecomment-4260509899
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I'm not clear in the question / intention of the comment. 

- We used to always update based on latest commit. 
- Yes, we did have some that manually inserted `HEAD`. We can remove that when it was an accident. 
- I manually switched some from `,,` to `,HEAD,` to avoid massive regressions

My concern is if there are MORE plugins that are on `,,` that will rollback TOO FAR and should be switched to `HEAD`. 

I want everything switched to releases that support it, but some plugins stopped cutting releases and have large gaps from last release to what is currently available to users with `HEAD` based approach. I don't want to rug pull fixes/functionality from months / years ago.
