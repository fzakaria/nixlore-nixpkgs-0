From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hicolor-icon-theme: add patch to support 1024x1024 resolution
Date: Wed, 15 Apr 2026 14:33:06 +0000
Message-ID: <497432.c4252945348@nixpkgs.nixlore.dev>
In-Reply-To: <497432@nixpkgs.nixlore.dev>
References: <497432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497432#issuecomment-4252945348
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might be overlooking something, but why are we not simply renaming the `hicolor/1024x1024` output directories to `512x512@2`, which is already supported upstream and essentially does the same thing? I think that combined with _also_ providing a resized `512x512` variant (so #508397) is the better solution at the moment.

Edit: see my comment at https://github.com/NixOS/nixpkgs/issues/428824#issuecomment-4255463416
