From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/audit{,d}: add `package` option
Date: Thu, 08 Jan 2026 20:41:41 +0000
Message-ID: <476568.r3641225525@nixpkgs.nixlore.dev>
In-Reply-To: <476568@nixpkgs.nixlore.dev>
References: <476568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476568#pullrequestreview-3641225525
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Both should have their own separate `package` option that independently default to `pkgs.audit`.

> actually, since one enables another, i need to find a way to sync the packages, if possible

I don't think that's necessary and probably not all that useful.
