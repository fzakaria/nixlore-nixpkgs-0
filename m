From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovn: 25.09.0 -> 25.09.1
Date: Fri, 12 Dec 2025 02:10:50 +0000
Message-ID: <470037.c3644595117@nixpkgs.nixlore.dev>
In-Reply-To: <470037@nixpkgs.nixlore.dev>
References: <470037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470037#issuecomment-3644595117
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens I posted this here since I can't push to your branch. It includes a new patch to disable another scapy test.

But it still fails, now at least not hanging, in:

```
ovn> ## ----------------------- ##
ovn> ## ovn 25.09.1 test suite. ##
ovn> ## ----------------------- ##
ovn> 675: ovn -- check CoPP config -- parallelization=yes FAILED (ovn-northd.at:4109)
```

We'll need to solve it before merging. I may take a look later this week. Feel free to take the change from here into your PR - or close your PR and designate this one the new main one.
