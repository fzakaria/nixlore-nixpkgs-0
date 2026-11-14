From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/forgejo: add mailers option, fix sendmail
Date: Sat, 14 Nov 2026 21:24:31 +0000
Message-ID: <581865.c6884421074@nixpkgs.nixlore.dev>
In-Reply-To: <581865@nixpkgs.nixlore.dev>
References: <581865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581865#issuecomment-6884421074
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pyrox0, I'm undecided on this PR.
> 
> On the hand sendmail support requires weakening the systemd hardening, on the other hand it does not really bring too much of a benefit. Was just easy to add for me because of the previous work on the gitea module.
> 
> I can provide the tests, but only if forgejo module maintainers actually want the feature. What you think?

Personally I see no need for it, but I am not trying to speak on behalf of all the module maintainers fwiw. Apparently, according to https://github.com/NixOS/nixpkgs/pull/467564, using msmtp with protonmail's bridge works without loosening the systemd hardening, so these changes may not be needed.
