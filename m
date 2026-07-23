From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: remove gtk2 support where it is off by default
Date: Thu, 23 Jul 2026 13:25:59 +0000
Message-ID: <544746.rc3638443784@nixpkgs.nixlore.dev>
In-Reply-To: <544746.patch.930f6c53398b@nixpkgs.nixlore.dev>
References: <544746@nixpkgs.nixlore.dev> <544746.patch.930f6c53398b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544746#discussion_r3638443784
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davmail/package.nix b/pkgs/by-name/da/davmail/package.nix

I'm happy with this for Davmail.

I wonder if we could please add a deprecation notice in the release notes, though, given this is a breaking change... or could be, for some Davmail users.
