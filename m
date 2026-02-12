From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prusa-slicer,super-slicer: migrate to by-name
Date: Thu, 12 Feb 2026 01:41:31 +0000
Message-ID: <485485.rc2796364398@nixpkgs.nixlore.dev>
In-Reply-To: <485485.patch.1522cd9e1132@nixpkgs.nixlore.dev>
References: <485485@nixpkgs.nixlore.dev> <485485.patch.1522cd9e1132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485485#discussion_r2796364398
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/super-slicer/0001-fix-assertion-using-hide-in-destroy.patch b/pkgs/by-name/su/super-slicer/0001-fix-assertion-using-hide-in-destroy.patch

A bit unfortunate that we need to duplicate this patch, but other options like keeping `old.patches` (which adds an extra, probably unneeded patch)` or keeping this patch by filtering `old.patches` are uglier.
