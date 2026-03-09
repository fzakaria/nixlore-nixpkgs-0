From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/taskchampion-sync-server: use DynamicUser after 26.05
Date: Mon, 09 Mar 2026 16:49:07 +0000
Message-ID: <494338.c4025190472@nixpkgs.nixlore.dev>
In-Reply-To: <494338@nixpkgs.nixlore.dev>
References: <494338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494338#issuecomment-4025190472
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't systemd automatically migrate that directory even?

I don't think so.

> DynmaicUser is always pain but making it conditional on stateVersion is just pain in another corner.

That logic is not too hard to grasp IMO.
