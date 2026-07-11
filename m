From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pfixtools: pcre -> pcre2
Date: Sat, 11 Jul 2026 15:45:21 +0000
Message-ID: <532824.c4947237151@nixpkgs.nixlore.dev>
In-Reply-To: <532824@nixpkgs.nixlore.dev>
References: <532824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532824#issuecomment-4947237151
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I'm curious as to why you think this is within the bounds of the AI policy? It looks to me like you have pasted claude's output verbatim. 

> Before submission, they must establish a reasonable level of understanding of the contribution and expectation of its correctness. 

I do not get the sense that if this ends up breaking, that you have the understanding to diagnose and traige what broke. 

The purpose of the AI policy (as i interpret it) is to ensure that contributions are done by humans. This way the humans gain the understanding necessary to work in nixpkgs. When something breaks, these humans can fix it, since they wrote what broke in the first place. 

I understand you only want to help with a quick fix! Unfortunately, if nobody owns and understands your code, we're not actually fixing anything. Just creating tech debt.
