From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Drop `resholve` to unblock Python 2.7 removal
Date: Fri, 01 May 2026 09:56:10 +0000
Message-ID: <515180.c4358789125@nixpkgs.nixlore.dev>
In-Reply-To: <515180@nixpkgs.nixlore.dev>
References: <515180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515180#issuecomment-4358789125
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Dropping python2 is not purely aesthetical.

Not making it available outside Oil expressions has its merits, but removing a Python2 used as almost a vendored fork and only applied to trusted input and only running a text-to-text task and with an upstream for this vendoring with incentives to patch if it ever misbehaves with a newer compiler — no, this is a purely aesthetical thing. 

> Why? The script can use e.g. `nix run github:abathur/resholve`.

Putting more unstable features into Nixpkgs update scripts is no better
