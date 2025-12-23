From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: add enableRecommendedAlgorithms option
Date: Tue, 23 Dec 2025 22:42:58 +0000
Message-ID: <471330.c3688148273@nixpkgs.nixlore.dev>
In-Reply-To: <471330@nixpkgs.nixlore.dev>
References: <471330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471330#issuecomment-3688148273
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `# The final segment in this IP is allocated according to the alphabetical order of machines in this test.`
> 
> Oh 😅 - that seems important.

Ha, good spot. ... did this ever pass? Why did I think otherwise?

Perhaps we can make the order-dependent test begin with "00-" or some such, to make its position predictable. I won't have time to do this for a week or so, but would be happy to see/review a change.
