From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.setuptools-rust: adjust setupHook inclusion condition
Date: Mon, 26 Jan 2026 12:29:28 +0000
Message-ID: <480005.c3799357774@nixpkgs.nixlore.dev>
In-Reply-To: <480005@nixpkgs.nixlore.dev>
References: <480005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480005#issuecomment-3799357774
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa & @ElvishJerricco , I'd like to merge the PR that reverts this:

- https://github.com/NixOS/nixpkgs/pull/482866

Before _this_ PR reaches `staging-next` and `master`. I'm 99% sure https://github.com/NixOS/nixpkgs/pull/482866 is a more proper solution solution, and it targets `master` because it doesn't trigger too many rebuilds.
