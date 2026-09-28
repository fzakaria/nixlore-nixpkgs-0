From: "y0usaf" <y0usaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.nixConf: deduplicate list values
Date: Mon, 28 Sep 2026 23:16:00 +0000
Message-ID: <566881.c5880446248@nixpkgs.nixlore.dev>
In-Reply-To: <566881@nixpkgs.nixlore.dev>
References: <566881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566881#issuecomment-5880446248
X-GitHub-Login: y0usaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the write-up. I checked your examples and yep, the path and nested list cases still come out duplicated, so this isn't the right place for it. Nix treats duplicates as no-ops anyway, so it's only cosmetic. Closing in favor of #568009.
