From: "dastarruer" <dastarruer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: `firefox --new-instance` fails
Date: Sun, 13 Sep 2026 22:40:17 +0000
Message-ID: <562909.c5656665334@nixpkgs.nixlore.dev>
In-Reply-To: <562909@nixpkgs.nixlore.dev>
References: <562909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562909#issuecomment-5656665334
X-GitHub-Login: dastarruer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `--new-instance` opens a new instance of the default profile.
> 
> Therefore, if an instance already exists it cannot open a new one. You can only run one instance (but multiple windows) of a single profile.

I’m so sorry, I just realized my script uses `firefox —new-window`, not `—new-instance`, so that would’ve been why it worked previously. Maybe this is reproducible instead?
