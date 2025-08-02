From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_6: init 3.6.4
Date: Sat, 02 Aug 2025 20:45:43 +0000
Message-ID: <430436.c3146716044@nixpkgs.nixlore.dev>
In-Reply-To: <430436@nixpkgs.nixlore.dev>
References: <430436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430436#issuecomment-3146716044
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nits for days (I understand most of those are also applicable to other etcd derivations so I guess they are best addressed once we do introduce a `common.nix` or the like).

First, I'm happy you are here. Please, understand my comment as informative and not really complaining. :-)

`etcd` upkeep in nixpkgs is delayed/lacking. If you check history, you'll see I have done lots of upkeep for it. But I don't aim for perfection because I don't have the time/priority for sorting everything. I try to move things forward as much as possible, particularly the most critical parts. By now I've given up on the expectation of perfection. As usual, the wants are many, but the capabilities are limited. And I agree, update script, tests, and even package could be abstracted. Also, other things.

If I did not upstream this PR without tests, what would happen is eventual code drift. Then, next time I'd have to sort the code drift instead of tackling tests, or something else. I'd rather do multiple iterations of contributions than try to sort everything at once and fail. The review also happens to be easier. The PR is incremental since most is a copy and paste of what already exist. The priority would be to have the package available and working. Whenever clean-up happens, it would happen from having a solid working reference which is better. (Only refactoring. No updates or extra things.)
