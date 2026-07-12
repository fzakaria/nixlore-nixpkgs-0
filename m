From: "willowispll" <willowispll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/specialisation: add `specialisation.<name>.toplevel` option
Date: Sun, 12 Jul 2026 16:30:01 +0000
Message-ID: <532515.c4951919768@nixpkgs.nixlore.dev>
In-Reply-To: <532515@nixpkgs.nixlore.dev>
References: <532515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532515#issuecomment-4951919768
X-GitHub-Login: willowispll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MagicRB 

I use this for 3 weeks and can confirm that it works, can you give it a look? 

I use this to have both nixos and finix installed on the same logical drive and they share /boot and /nix/store. It can be useful to a lot of people and broaden the specialization's usecase. Would be amazing to have this feature because it helps with testing and improves user experience.  + it helps with disk space and simplifies dual-boot management

Testing:
It allows to rebuild both systems at the same time + I had zero crashes or bugs running this for almost a month.
