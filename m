From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_6: init 3.6.4
Date: Sun, 10 Aug 2025 20:36:40 +0000
Message-ID: <430436.c3172877082@nixpkgs.nixlore.dev>
In-Reply-To: <430436@nixpkgs.nixlore.dev>
References: <430436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430436#issuecomment-3172877082
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right. Of course. I just like to point out things I see when I look at something carefully. When I say "nit" I dont't expect anyone to do something about it. You might call it pointless to even leave the comment, but I guess there's a little bit of OCD if I don't point things out.... 😅 I hope you understand.

When it comes to initting a leaf package most of the time, if it works it works... but then we should indeed recognize that improvements can always be made.

That said, this PR looks good as long as we can still bypass `nixpkgs-vet`. Committers can't just merge PR's normally anymore when the "no PR failures" check is red...
