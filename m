From: "hishpeck" <hishpeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lycheeslicer: 7.6.6 -> 8.0.3
Date: Tue, 27 Oct 2026 23:04:19 +0000
Message-ID: <571796.c6455753220@nixpkgs.nixlore.dev>
In-Reply-To: <571796@nixpkgs.nixlore.dev>
References: <571796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571796#issuecomment-6455753220
X-GitHub-Login: hishpeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand your response. I wrote the comment and used AI for the bullet points of what was done and the other approaches since I was worried my explanation wouldn't be sufficient. If you look at rest of the conversation though, you can see that without the change around the machine id, the program won't pass the authentication stage getting the user stuck on the loading screen. For the second part though, now that I think about it, the handler may have been caused by a false alarm when I was trying to authenticate, so its possible I can get rid of this part. If not, the user wouldn't even be able to get to the point where the application checks for his license.
I don't think just bumping the version number is the right approach, as we would just end up with an broken application instead of the 7.6.6 which still works fine.
At the end of the day, maybe I'll just report the machine-id issue directly to Lychee and see if they can fix it on their end if you think this approach does more than a package in nixpkgs should.
