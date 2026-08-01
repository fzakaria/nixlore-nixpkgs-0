From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: v260.2 -> v261
Date: Sat, 01 Aug 2026 19:45:56 +0000
Message-ID: <525195.c5153115977@nixpkgs.nixlore.dev>
In-Reply-To: <525195@nixpkgs.nixlore.dev>
References: <525195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525195#issuecomment-5153115977
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We usually don't bump systemd versions in the stable release. If the current 260.x release has a broken `systemd-ssh-proxy`, that fix should be backported to a 260.x. Can you raise this upstream?
