From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/picom: refactor
Date: Mon, 13 Apr 2026 17:17:09 +0000
Message-ID: <473601.c4238292646@nixpkgs.nixlore.dev>
In-Reply-To: <473601@nixpkgs.nixlore.dev>
References: <473601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473601#issuecomment-4238292646
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Hello, so the idea about this PR is to remove (our hardcoded) nix-handled or nix-specific code where we need to manage/maintain our implemented options/configurations to keep up with the upstream. Instead of us having to maintain and implement every specific config of picom, we just let the user do it. This way there's less to manage, more to support and we stay up to date in (breaking) config changes with the upstream.

We can put all the hardcoded limits and all we want but this will confuse the user who is trying to work with the config. I believe that we should make this as simple as it can get. I mention a few things in my PR description as well, please read them. I also believe there are PRs/Issues that are in conflict and make things harder to manage/implement for users that are trying to work with picom (configuration) module.
