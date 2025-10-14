From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freifunk-meshviewer: init at 12.6.0
Date: Tue, 14 Oct 2025 19:04:27 +0000
Message-ID: <451741.c3403211027@nixpkgs.nixlore.dev>
In-Reply-To: <451741@nixpkgs.nixlore.dev>
References: <451741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451741#issuecomment-3403211027
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We still need to figure out the best way for linking in the config file. We could do that by symlinking to like `/etc/configfile`, which is created by the module, or we link the meshviewer files and the config to like `/run/meshviewer/files/` and so everything is at one place. What do you think?
