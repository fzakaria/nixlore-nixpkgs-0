From: "itzTheMeow" <itzTheMeow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] impactor: init at 2.7.1
Date: Mon, 19 Oct 2026 09:06:03 +0000
Message-ID: <554137.c6263645949@nixpkgs.nixlore.dev>
In-Reply-To: <554137@nixpkgs.nixlore.dev>
References: <554137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554137#issuecomment-6263645949
X-GitHub-Login: itzTheMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ive had this in my config for a while and only recently had to update it to upstream v2.7.1
here is the [patch](https://github.com/itzTheMeow/dotfiles/commit/13fd405470bfbe68a57fd411359373c020090d05.diff) with the new hashes/version. everything else appears to be the same [[changelog]](https://github.com/claration/impactor/releases/tag/v2.7.0)

before the upgrade (2.6.0) build would fail on a nonexistent github repo that was pointing toward the old PlumeImpactor github
