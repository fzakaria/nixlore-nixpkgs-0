From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud-notify_push: make extraApps.notify_push overridable
Date: Sun, 26 Oct 2025 13:27:58 +0000
Message-ID: <455437.c3448520962@nixpkgs.nixlore.dev>
In-Reply-To: <455437@nixpkgs.nixlore.dev>
References: <455437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455437#issuecomment-3448520962
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, mkForce works.
I just thought mkDefault is more correct, as that's how we set `package` options in modules.
Anyway, I'm outvoted.
