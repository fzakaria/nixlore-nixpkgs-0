From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] openttd: update, openttd-opengfx: init at 8.0, openttd-catcodec: init at 1.1, openttd-opensfx: init at 1.0.3, openttd-openmsx: init at 0.4.2
Date: Wed, 18 Nov 2026 00:46:44 +0000
Message-ID: <589395.c6965484946@nixpkgs.nixlore.dev>
In-Reply-To: <589395@nixpkgs.nixlore.dev>
References: <589395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589395#issuecomment-6965484946
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do they need to be versioned in line with `openttd`? If so, we probably need to use `_experimental-update-script-combinators`

It depends on the type of update, generally no, but on occasion new assets can be added.
Best to assume yes, so I have used `_experimental-update-script-combinators`.

> I have [another MR here](https://github.com/NixOS/nixpkgs/pull/581254) that will need to be rebased.

I have taken your commit to add `update.sh` for OpenTDD and integrated it into this patch set.
