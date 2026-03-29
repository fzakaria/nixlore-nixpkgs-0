From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux: force `i686-linux` on unsupported platforms
Date: Sun, 29 Mar 2026 00:35:49 +0000
Message-ID: <492186.rc3005529163@nixpkgs.nixlore.dev>
In-Reply-To: <492186.patch.11b761e60d23@nixpkgs.nixlore.dev>
References: <492186@nixpkgs.nixlore.dev> <492186.patch.11b761e60d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492186#discussion_r3005529163
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix

This `!config.allowAliases || isSupported` seems to be much more to blame than the config below.
