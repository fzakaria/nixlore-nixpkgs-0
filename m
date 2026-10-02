From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Fri, 02 Oct 2026 02:32:15 +0000
Message-ID: <569044.c5944520176@nixpkgs.nixlore.dev>
In-Reply-To: <569044@nixpkgs.nixlore.dev>
References: <569044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569044#issuecomment-5944520176
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> though there may be more later on, i haven't checked

Given how long Ceph generally takes to compile, I've added a link to a build on my Hydra in the above PR.
In case the tests there pass, we can merge the PR.
Should the tests fail, it'd be great if someone could check out the logs and see what broke and whether there's a fix around for it.

Oh, and apologies to @whispersofthedawn, in the middle of testing the upstream commits I ended up writing out a full commit in the ceph repo (which I have cloned anyway) and it ended up exactly like the diff you posted.
If you want me to add you as a commit co-author feel free to ping me.
Since the CI is already running I don't want to mess with this right now, but of course changing the metadata wouldn't require rerunning the CI if it passes, so I can do that as soon as we have the CI results.
