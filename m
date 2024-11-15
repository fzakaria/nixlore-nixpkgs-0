From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decide on a recursive attribute set tree flattening function
Date: Fri, 15 Nov 2024 17:44:25 +0000
Message-ID: <237776.c2479579753@nixpkgs.nixlore.dev>
In-Reply-To: <237776@nixpkgs.nixlore.dev>
References: <237776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237776#issuecomment-2479579753
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My personal liking is towards "collect" 
Especially because it is short and memorizable.
(Say hello: fairbairn threshold) 

I think the Initial implementation of collect wasnt generic enough. 

All of the linked PRs can be acheived using collect' from one of the PRs and sometimes wrapping it with listToAttrs. 

i think the Interface is good and Kind of Matches your Idea. I dislike that overly precise name (concatMapAttrsRecursiveUntil) because its to long and hard to type.

I will try  and collect all functions from those categories and see how to apply intuitive names for them. 


maybe we can also find a way that avoids creating an intermediate list for performance reasons.
