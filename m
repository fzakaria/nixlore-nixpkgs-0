From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oversteer: fix changelog url
Date: Thu, 30 Apr 2026 08:30:44 +0000
Message-ID: <515000.rc3166617536@nixpkgs.nixlore.dev>
In-Reply-To: <515000.rc3166610942@nixpkgs.nixlore.dev>
References: <515000@nixpkgs.nixlore.dev> <515000.rc3166610942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515000#discussion_r3166617536
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/oversteer/package.nix b/pkgs/by-name/ov/oversteer/package.nix

Or even better, switch to the `finalAttrs` pattern so we can reference the tag directly with `finalAttrs.src.tag`.
