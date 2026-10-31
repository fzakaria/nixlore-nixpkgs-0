From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelfUnstable: 0.18.0-unstable-2025-08-13 -> 0.19.2-unstable-2026-10-20
Date: Sat, 31 Oct 2026 11:20:22 +0000
Message-ID: <460897.c6542711583@nixpkgs.nixlore.dev>
In-Reply-To: <460897@nixpkgs.nixlore.dev>
References: <460897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460897#issuecomment-6542711583
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a brief moment the default `patchelf` got newer than `patchelfUnstable`, which was weird.  Now we basically swap that situation in the staging-next branch.

Quite a few packages use `patchelfUnstable`.  I tested that `firefox-bin` shows some pages.
