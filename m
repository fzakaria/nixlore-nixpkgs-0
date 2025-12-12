From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] knot-resolver_6: various fixes and improvements (see individual commits)
Date: Fri, 12 Dec 2025 21:33:00 +0000
Message-ID: <468844.c3648211982@nixpkgs.nixlore.dev>
In-Reply-To: <468844@nixpkgs.nixlore.dev>
References: <468844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468844#issuecomment-3648211982
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Except for the `constants.py` it should be fairly simple to wire the manager in the base package. We could probably just build the manager in a sub-drv and copy/link everything into a final ouput and move the `substitute` to the primary drv
