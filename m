From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libunity: drop
Date: Mon, 05 Oct 2026 02:18:02 +0000
Message-ID: <570175.c5986983216@nixpkgs.nixlore.dev>
In-Reply-To: <570175@nixpkgs.nixlore.dev>
References: <570175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570175#issuecomment-5986983216
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar What exactly are you missing in the commit messages? Do you mean the Electron 44 release notes link?
Just to clarify, since I think you commented something similar on another PR of mine recently: I generally place higher standards of proof on commit messages compared to PR descriptions. Sometimes I am not sure about the validity of a certain reason or about the accuracy of some information, in such cases I only add additional commentary about it in the PR description and not in the comment.
Specifically in this case, assuming you're referring to the discord/electron thing: I am simply not sure whether the Electron 44 change is the underlying cause, since I could only find some vague references to the connection between Electron and libunity.
Another example would be the (usually rather correct) Arch Wiki which says that (https://wiki.archlinux.org/title/Discord#Notification_badge_is_missing)
> Discord can display a badge showing the number of unread mentions on the taskbar icon. If the badge is not displayed, verify that the [libunity](https://aur.archlinux.org/packages/libunity/) AUR package is installed, as it is required for this feature to work." 

Now, my suspicion is that this hasn't been updated in a while now and is simply outdated, but I'm not even sure which feature they mean and thus can't really verify with certainty that libunity is not required anymore.

Sorry for the rather verbose answer, just wanted to clarify what my thought process was.
