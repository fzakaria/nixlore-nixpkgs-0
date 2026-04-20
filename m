From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kloak: init at 0.7.8-1
Date: Mon, 20 Apr 2026 13:02:52 +0000
Message-ID: <507060.rc3110812205@nixpkgs.nixlore.dev>
In-Reply-To: <507060.rc3110754435@nixpkgs.nixlore.dev>
References: <507060@nixpkgs.nixlore.dev> <507060.rc3110754435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507060#discussion_r3110812205
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/kloak/package.nix b/pkgs/by-name/kl/kloak/package.nix

You need to pass the environment with `sudo -E`, see `man kloak` @PerchunPak
