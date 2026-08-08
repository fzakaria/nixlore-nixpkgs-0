From: "MulpinKR" <MulpinKR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-cleanup: init at 0.1.0
Date: Sat, 08 Aug 2026 12:38:05 +0000
Message-ID: <550243.c5226135738@nixpkgs.nixlore.dev>
In-Reply-To: <550243@nixpkgs.nixlore.dev>
References: <550243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550243#issuecomment-5226135738
X-GitHub-Login: MulpinKR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @SandaruKasa.

I've addressed both points:

1. **Steam shader-cache cleanup removed** the script no longer touches Steam at all (also removed the `steamapps/common` handling which could have been destructive).
2. **Fixed several bugs** found while cleaning this up: a missing import, an off-by-one in the generation keep count (`--delete-generations +N`), broken size parsing in the final report, and dead python code.

The PR description now follows the template. It's still a draft pending CI - happy to adjust scope further.
