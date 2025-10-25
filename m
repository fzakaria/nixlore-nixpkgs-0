From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud-notify_push: make extraApps.notify_push overridable
Date: Sat, 25 Oct 2025 14:03:35 +0000
Message-ID: <455437.c3446737651@nixpkgs.nixlore.dev>
In-Reply-To: <455437@nixpkgs.nixlore.dev>
References: <455437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455437#issuecomment-3446737651
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I doubt anyone actually uses a *custom* notify_push app rather than the one from Nixpkgs. But I do think we should allow it to be customized with lib.mkForce.
