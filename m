From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deezer-enhanced, keybase-gui: mark as vulnerable due to EOL vendored Electron
Date: Fri, 06 Nov 2026 21:33:23 +0000
Message-ID: <584083.r5807321701@nixpkgs.nixlore.dev>
In-Reply-To: <584083@nixpkgs.nixlore.dev>
References: <584083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584083#pullrequestreview-5807321701
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that the electron binaries contain the respective version strings for the detected Electron versions and that these Electron versions are EOL
- Verified that attempting to build either package fails eval by default (as expected)
- Also noticed that `deezer-enhanced` is missing a `meta.sourceProvenance` to declare that it's shipping native code (@minegameYTB in case you want to pick this up at some point when the package isn't using a vulnerable Electron version anymore)

We've received approvals from maintainers of both packages, so I'm going to go ahead and merge this.

Reviewed-by: thunze <thunze@users.noreply.github.com>
