From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: fix check of config file
Date: Sat, 21 Mar 2026 15:08:15 +0000
Message-ID: <501959.c4103530511@nixpkgs.nixlore.dev>
In-Reply-To: <501959@nixpkgs.nixlore.dev>
References: <501959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501959#issuecomment-4103530511
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO the PR is not worth backporting:
- it is only a fix for a check that was not running, there is no impact for users that already had valid configurations,
- the check will probably make builds fail for a non nul number of users that do some complex stuff with their configuration (eg. rely on impure imports).
