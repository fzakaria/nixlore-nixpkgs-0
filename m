From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] losslesscut, losslesscut-bin: update to 3.70.2
Date: Tue, 24 Nov 2026 18:46:50 +0000
Message-ID: <592557.c7141141304@nixpkgs.nixlore.dev>
In-Reply-To: <592557@nixpkgs.nixlore.dev>
References: <592557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592557#issuecomment-7141141304
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for my mistake, at a glance it felt like a "SNAPSHOT" version of it, I should have looked more into it.

Nevermind. It was my mistake not checking the update script carefully enough to prevent it from going nut.

> Is the change for the `losslesscut-bin` package still valid?

I think so.

In addition, it should probably be marked insecure on `master` to highlight the security implication of the Electron 42 EOL, but let's ping @teutat3s   for input on this matter first.

> Also, my goal was to backport both packages on the latest stable version to the release branch after this PR. If we decide to update and backport the `losslesscut-bin` package, what should be done about `losslesscut` since it does not have a commit on `master` for the `3.70.2` version?

I tried to backport the source built `losslesscut`, but was blocked by the `master`-only yarn-berry update that changes the FOD hashes (therefore backward incompatible).

I am uncertain whether our users would prefer a newer `losslesscut-bin` version or a consisstent `losslesscut` and `losslesscut-bin` version.

Pinging @Br1ght0ne and @shelvacu
