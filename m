From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmodplug: enable strictDeps, __structuredAttrs, modernize
Date: Sat, 05 Dec 2026 12:00:33 +0000
Message-ID: <595655.rc4810845727@nixpkgs.nixlore.dev>
In-Reply-To: <595655.patch.6224018c01b6@nixpkgs.nixlore.dev>
References: <595655@nixpkgs.nixlore.dev> <595655.patch.6224018c01b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595655#discussion_r4810845727
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmodplug/package.nix b/pkgs/by-name/li/libmodplug/package.nix

Should use `--replace-fail` if possible here.
