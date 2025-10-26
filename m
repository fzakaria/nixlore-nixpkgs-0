From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] {python3packages.py,}meshlab: 2023.12 -> 2025.07 + use system dependencies , and update dependencies
Date: Sun, 26 Oct 2025 14:44:07 +0000
Message-ID: <445078.c3448599442@nixpkgs.nixlore.dev>
In-Reply-To: <445078@nixpkgs.nixlore.dev>
References: <445078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445078#issuecomment-3448599442
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `openscad-unstable` build for anyone with the fix? For me it fails to find `lib3mf` header `Common/Platform/NMR_WinTypes.h`.

On the other hand, it seems to be already a problem on `master`, so we can defer it to the follow-up

(The changes look reasonable to me and `openscad-unstable` is the only failure in `nixpkgs-review`)
