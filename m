From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: retain the runtime state file
Date: Sun, 18 Oct 2026 22:45:21 +0000
Message-ID: <575772.c6256103438@nixpkgs.nixlore.dev>
In-Reply-To: <575772@nixpkgs.nixlore.dev>
References: <575772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575772#issuecomment-6256103438
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A more resilient and future proof change would be for us to use `/var/lib/frigate` for `CONFIG_FILE` location in the first place. Then whatever other such instances would work transparently. And it shouldn't be a huge deal for us to overwrite the config in `/var/lib/frigate` on startup. LMK if you'd prefer that. Because I would, but wasn't sure how attached anybody might be to the config living in `/run`.
