From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: fix systemdLibs dependency
Date: Thu, 14 Aug 2025 13:31:58 +0000
Message-ID: <433641.c3188473614@nixpkgs.nixlore.dev>
In-Reply-To: <433641@nixpkgs.nixlore.dev>
References: <433641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433641#issuecomment-3188473614
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice, just for my own info, to compare the closure size, before and after this patch.

yes! it would be great to see some real numbers on that! to be clear though... the improvements only help users who aren't running nixos... and only if no other dependencies are pulling in `systemd`, of course

please do share your results if you don't mind @drupol :heart:

i miss the days when the PR template asked users to include that information... :sweat_smile:
