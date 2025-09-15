From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma-applet-resources-monitor: init at 3.1.1
Date: Mon, 15 Sep 2025 09:00:55 +0000
Message-ID: <443059.c3291130726@nixpkgs.nixlore.dev>
In-Reply-To: <443059@nixpkgs.nixlore.dev>
References: <443059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443059#issuecomment-3291130726
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do not squash everything, now you have foreign changes in your only commit. switch to your branch, `git reset --hard e07ea7c0c73cbffe4f41de37eb9c5ced6da442fd` (this is your last good commit) and `git rebase master` with no extra flags
