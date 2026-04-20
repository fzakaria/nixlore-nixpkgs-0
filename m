From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.kate: split kwrite into a separate app
Date: Mon, 20 Apr 2026 19:22:38 +0000
Message-ID: <511733.c4283651434@nixpkgs.nixlore.dev>
In-Reply-To: <511733@nixpkgs.nixlore.dev>
References: <511733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511733#issuecomment-4283651434
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit




If you can find someone who things it’s big enough of an issue to justify spending the time on it (or if you do it yourself of course), I don’t think the PR wouldn’t get approved, but I wouldn’t hold my breath if you are waiting for someone else.



You have chosen to use a DE with tons of dependencies. Many of which you will never use. Why is this one special? And if the launcher is the issue, you can (declaratively) write a .desktop file that sets Hidden=true in order to hide it from the launcher.
