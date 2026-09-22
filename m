From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams/gaming: init
Date: Tue, 22 Sep 2026 16:06:18 +0000
Message-ID: <565441.c5779804601@nixpkgs.nixlore.dev>
In-Reply-To: <565441@nixpkgs.nixlore.dev>
References: <565441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565441#issuecomment-5779804601
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wondering about `meta.teams` use, I don't think it's unreasonable to use it for some packages, the question in my mind is which we use it for; should it be for the the quick and easy to update packages that are going to 95% of the time succeed with the bot, so that updates get pushed through quicker, or should it be added to the more complicated packages which are more likely to require manual intervention for updates?

My gut feeling is that using it for both would be too many notifications, but I'm open to it if y'all think it would be fine.
