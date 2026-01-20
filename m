From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weblate: run pytest unit tests
Date: Tue, 20 Jan 2026 16:03:14 +0000
Message-ID: <475943.rc2709025788@nixpkgs.nixlore.dev>
In-Reply-To: <475943.rc2706773618@nixpkgs.nixlore.dev>
References: <475943@nixpkgs.nixlore.dev> <475943.rc2706773618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475943#discussion_r2709025788
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix

Test failures pointed me to add these missing runtime inputs. I'll add a separate commit
