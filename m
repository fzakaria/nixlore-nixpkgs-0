From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musescore: fix qtdeclarative crash
Date: Wed, 03 Jun 2026 13:28:29 +0000
Message-ID: <527324.c4612825352@nixpkgs.nixlore.dev>
In-Reply-To: <527324@nixpkgs.nixlore.dev>
References: <527324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527324#issuecomment-4612825352
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * MuseScore has been broken since 2026-04-07 (as you analyzed), and no one opened an issue before

I think this is a strong reason to do merge this :) So at least for a month or so it will work properly.

> * This would probably be reverted when #527323 comes to master

Yes I agree, and naturally I will revert the commit here which will cause the patch to fail to apply.
