From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud-notify_push: automatically install notify_push nextcloud app
Date: Sun, 09 Nov 2025 15:06:41 +0000
Message-ID: <451501.c3508437676@nixpkgs.nixlore.dev>
In-Reply-To: <451501@nixpkgs.nixlore.dev>
References: <451501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451501#issuecomment-3508437676
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By default, the module enables the app store if no `extraApps` are set, and disables it if there are. So my apps weren't getting updated.

I think that makes things very confusing after this PR and I would add another breaking change that by default disables mutable apps, regardless of notify_push.
