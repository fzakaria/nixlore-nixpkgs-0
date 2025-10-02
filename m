From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: First-class GitHub team support for review requests
Date: Thu, 02 Oct 2025 14:11:00 +0000
Message-ID: <447514.c3361399268@nixpkgs.nixlore.dev>
In-Reply-To: <447514@nixpkgs.nixlore.dev>
References: <447514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447514#issuecomment-3361399268
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand what this is going for. Imho, there is no need to make a difference between team-list and GitHub team. Currently, company teams are allowed in team-list, so they should be allowed in GitHub teams. I don't see the problem with that. (Edit: Ah, I see that Philip was against that in https://github.com/NixOS/nixpkgs/issues/447514#issuecomment-3352906139)

> I do see the problem with allowing either of that in general, as outlined above.

Yep, I'm talking about SC deciding whether a company can have a team at all, both in the `team-list.nix` and the GitHub teams. This would indeed be a limitation compared to the status quo.

> Opaque names don't solve the problems that I mentioned with company teams: lack of ownership.

If I understand you correctly, I have addressed this in an [above comment](https://github.com/NixOS/nixpkgs/issues/447514#issuecomment-3360801658), copying here for convenience:

> There is a general question to be asked, though, whether we want company teams at all. From my own perspective, dealing with company teams was, so far, always negative: In reality one of the members of the team is active and maintaining packages - and most other members are just sitting idle, but not really doing anyone. Now, that might not be true for every company, but a company team, by definition, has a much higher chance of ending up like this: Members are not subscribed to the team because of interest in maintaining certain packages, but because of belonging to that company.

This is a fair question, I have also experienced similar problems in the past. We're actually hoping that the round-robin (or "equal-load") assignments will help with this issue.

If everyone on the team gets pinged for everything that the team maintains, "notification fatigue" can quickly set in, most people on the team get into the habit of ignoring the notification and letting "someone else" deal with it. This leads to the situation you've described, where the most active member of the team gets increasingly more workload pushed onto them, eventually becoming the only active member.

If you only get pinged for a few PRs a month, it's much easier to deal with; and, if you know that you're the only person on the team who got pinged and there's no-one else who will look at it, there's a lot more pressure (in a good way) to review the PR yourself.

---

Personally, I have seen similar project-management techniques (assigning specific tasks to specific people, rather than to a team at large) do wonders for productivity internally.
