From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Tue, 02 Jun 2026 22:51:01 +0000
Message-ID: <521962.r4413572868@nixpkgs.nixlore.dev>
In-Reply-To: <521962@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#pullrequestreview-4413572868
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 711acd69a3e873c60c42165fe4af0e70f31f6432 commit's message the package name is still typo'd.

@stepbrobd did you have a chance to test the darwin build / check the darwin bundle?

@teto interesting that the binary doesn't do anything for you on linux (GUI doesn't open, no logs IIUC). It works on my X11 machine and also in a Wayland KDE Plasma VM. I'm somewhat curious to find out how it broke for you, would you mind sharing your config pinned to a commit where you experienced it so I can try it in a VM?
