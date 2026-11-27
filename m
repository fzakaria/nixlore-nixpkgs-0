From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ocrmypdf: 17.13.0 -> 17.14.2
Date: Fri, 27 Nov 2026 18:10:09 +0000
Message-ID: <586831.c7225200281@nixpkgs.nixlore.dev>
In-Reply-To: <586831@nixpkgs.nixlore.dev>
References: <586831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586831#issuecomment-7225200281
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

about the commit removing a broken patch from sane-backends: I cherry-picked it on nixos-unstable-small and
-  the patch is not broken
- removing it actually breaks cross on sane-backends
can you elaborate on this change?
