From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio-bionic: init at 1.1.1-5
Date: Thu, 23 Jul 2026 17:15:54 +0000
Message-ID: <543744.c5061289636@nixpkgs.nixlore.dev>
In-Reply-To: <543744@nixpkgs.nixlore.dev>
References: <543744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543744#issuecomment-5061289636
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added them back and myself as a maintainer, updater bombs out when it gets to them as there's no linux builds available yet...  Also fixed the `exit 0` bug which would skip if there weren't new versions for all variants.
