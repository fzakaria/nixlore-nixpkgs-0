From: "RossBrunton" <RossBrunton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/matrix-appservice-discord: `nodeAppDir` missing error after update to 26.05
Date: Fri, 05 Jun 2026 17:12:30 +0000
Message-ID: <527654.c4633799498@nixpkgs.nixlore.dev>
In-Reply-To: <527654@nixpkgs.nixlore.dev>
References: <527654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527654#issuecomment-4633799498
X-GitHub-Login: RossBrunton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, looks a WorkingDirectory isn't needed (at least in my system). I've opened up a PR to remove it.
