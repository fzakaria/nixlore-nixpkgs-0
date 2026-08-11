From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: generate metadata correctly for abi variants
Date: Tue, 11 Aug 2026 00:28:08 +0000
Message-ID: <543811.c5247606271@nixpkgs.nixlore.dev>
In-Reply-To: <543811@nixpkgs.nixlore.dev>
References: <543811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543811#issuecomment-5247606271
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test suite now passes.

Found more issues with `repo.json` so that is now regenerated based on `a137f263af92`.

The tags are not sufficient to determine the image path correctly in all cases nor the image's ID. Instead the path is driven from the xml source path while the ID is based on Google's `path` which is a 4-part ID.
