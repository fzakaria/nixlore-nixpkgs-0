From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/thermald: follow upstream as much as possible
Date: Fri, 13 Nov 2026 16:13:36 +0000
Message-ID: <587565.r5894375039@nixpkgs.nixlore.dev>
In-Reply-To: <587565@nixpkgs.nixlore.dev>
References: <587565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587565#pullrequestreview-5894375039
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM 
- Tested on a Skylake Xeon
- A SIGKILL restarts after 5 s
- A clean stop stays down
- D-Bus activation through the alias works

Reviewed-by: savyajha <savyajha@users.noreply.github.com>
