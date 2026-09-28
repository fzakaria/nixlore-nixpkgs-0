From: "Kaukov" <Kaukov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlit-tui: use pymysql instead of mysql-connector
Date: Mon, 28 Sep 2026 19:38:29 +0000
Message-ID: <531545.c5877115247@nixpkgs.nixlore.dev>
In-Reply-To: <531545@nixpkgs.nixlore.dev>
References: <531545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531545#issuecomment-5877115247
X-GitHub-Login: Kaukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have taken the liberty to create a new PR - #567988. It addresses the MySQL connector issue while also fixing the SSH tunneling support by using the correct version of `paramiko`. It's a draft at the moment because it depends on another PR I created that enables versioning support for `paramiko`.

I'll keep an eye on this PR as well and if it gets merged first, I'll rebase my PR so it only affects the `paramiko` change.
