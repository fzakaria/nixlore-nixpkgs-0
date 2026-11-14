From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/forgejo: add mailers option, fix sendmail
Date: Sat, 14 Nov 2026 14:59:23 +0000
Message-ID: <581865.c6879281420@nixpkgs.nixlore.dev>
In-Reply-To: <581865@nixpkgs.nixlore.dev>
References: <581865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581865#issuecomment-6879281420
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pyrox0, I'm undecided on this PR.

On the hand sendmail support requires weakening the systemd hardening, on the other hand it does not really bring too much of a benefit. Was just easy to add for me because of the previous work on the gitea module.

I can provide the tests, but only if forgejo module maintainers actually want the feature. What you think?
