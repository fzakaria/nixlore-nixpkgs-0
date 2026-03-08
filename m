From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lakefs: init at 1.79.0
Date: Sun, 08 Mar 2026 23:23:17 +0000
Message-ID: <493539.rc2902591326@nixpkgs.nixlore.dev>
In-Reply-To: <493539.patch.85744ca11da6@nixpkgs.nixlore.dev>
References: <493539@nixpkgs.nixlore.dev> <493539.patch.85744ca11da6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493539#discussion_r2902591326
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lakefs/package.nix b/pkgs/by-name/la/lakefs/package.nix

please use the `versionCheckHook` instead of manually implementing this
