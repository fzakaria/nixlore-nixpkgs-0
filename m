From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "gnupg25: init at 2.5.24"
Date: Sat, 05 Dec 2026 17:19:53 +0000
Message-ID: <597953.c7442056624@nixpkgs.nixlore.dev>
In-Reply-To: <597953@nixpkgs.nixlore.dev>
References: <597953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597953#issuecomment-7442056624
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm asking you again: can we undo the change and focus on the original PR which seems ready?
> 
> You don't need to revoke my PR to merge yours. Just rebase your PR on top of the current `master` and then merge it. You can make any improvement or technical change to the package that you want without revoking it first.

Nixpkgs does not operate on first-merge-wins. The review process is important. I would be very nervous to send the signal to many contributors that this amount of work can be ignored just because there's an already existing PR inside the tree. Your commits do not contain any `Co-authored-by` marker, no acknowledgement of the prior work.

We can revoke it first, land the other PR, and you can perform any improvements on the top of it that you wanted to do.

> 
> Out of curiosity: In what way is your PR actually different from mine? It seems to me that now that you've copied my patches, the only difference between the two is attribute name the package is stored under?

I'm not the domain expert for GnuPG and I'm only acting for conflict resolution here. That being said, you say "your" patches, aren't those from FreePG contributors? Breitmoser, signed by dkg who participated in the previous thread.

Both PRs differ wrt to 0003 and 0023 patches which are different in contents. Ultimately, the two PRs are slightly different and that's beyond the point.

The attribute name is equally important, experimental does not communicate the same as without and having the two of them does not make a lot of sense.

---

I opened this change because the discussion was unfinished, nothing in the past hours has closed that discussion. I'm more than happy to try to work out a call or a group chat with the GnuPG maintainers and you @peti if you want to get an opportunity to mend things up. I have timeboxed my intervention here and the allowance is coming to an end.

I'd love to convince you to work with us and follow the proposal I made above which give a chance to reinstate authorship, correctness, accurate communication of the state of these programs.

If this doesn't happen, using the authority of @NixOS/nixpkgs-core, this revert will be merged in the next hours (ideally, before `nixos-unstable` moves and as late as the other PR gets merged). The justifications for that decision have been provided in this PR and I believe everything has been said.

As a result, if this is reverted again without a maintainer decision, Nixpkgs core will treat it as an escalation and hand the case to the moderation team.

To re-iterate, this is not a judgement of the quality of your work neither I think you are acting in bad faith. Frustrations around maintainers gate-keeping important changes are understandable but there are processes you could appeal to in such a large social project, including under emergency timelines such as heightened PQC risks. You have not demonstrated the recourse to any of them.

Thank you for your understanding and your contributions to Nixpkgs. I am sorry I cannot do better.
