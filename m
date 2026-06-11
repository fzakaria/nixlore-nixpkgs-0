From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Thu, 11 Jun 2026 21:05:39 +0000
Message-ID: <530106.r4480606883@nixpkgs.nixlore.dev>
In-Reply-To: <530106@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#pullrequestreview-4480606883
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Alright. Ran the tests, the breaks i ran into all have either been fixed or were caused at some earlier time outside this PR. I agree with the approach and the motivation.

I *do* expect this to break some peoples system. I think this is acceptable and necessary in this case. I am happy with this PR, though i am not quite sure how trigger-happy i should be with the merge button here. First time i knowingly am approving something i expect will break quite some setups.

We got a go-ahead from cosmic, gnome, plasma afaict. Not sure who else we would need/want to wait for.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
