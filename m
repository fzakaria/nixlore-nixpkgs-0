From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Tue, 27 Jan 2026 19:32:19 +0000
Message-ID: <427528.c3807119126@nixpkgs.nixlore.dev>
In-Reply-To: <427528@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#issuecomment-3807119126
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally we could detect usages of eduroam or tpm and then relax the sandbox or we add options where those are allowed per default and people can lock it more down.

I think most of the users who reported a problem didn't have a declarative configuration, in which case an option to manually disable the hardening is still required. Otherwise, it could probably be done if someone provides some examples.

> Maybe it is also worth to take another look at the release notes and expand them

Yeah, I'm also working on improving the manual, which was very outdated and incomplete. See https://github.com/NixOS/nixpkgs/pull/483534
