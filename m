From: "Borgvall" <Borgvall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut2004: init at OldUnreal patch 3374-preview-23
Date: Wed, 27 May 2026 20:37:27 +0000
Message-ID: <519077.c4558471567@nixpkgs.nixlore.dev>
In-Reply-To: <519077@nixpkgs.nixlore.dev>
References: <519077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519077#issuecomment-4558471567
X-GitHub-Login: Borgvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is some discussion about preventing the ut1999 package to redownload the ISO-files on [discourse](https://discourse.nixos.org/t/preventing-ut1999-iso-redownloads/77870). Consider providing the `iso` derivation via `passthru` and/or splitting up a `ut2004-data` package to keep the needed rebuilds minimal.
