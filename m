From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] software-center: init at 0.1.2
Date: Wed, 11 Feb 2026 18:47:46 +0000
Message-ID: <489446.rc2794896777@nixpkgs.nixlore.dev>
In-Reply-To: <489446.patch.10064ffdfbd0@nixpkgs.nixlore.dev>
References: <489446@nixpkgs.nixlore.dev> <489446.patch.10064ffdfbd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489446#discussion_r2794896777
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/software-center/nixos-appstream-data.nix b/pkgs/by-name/so/software-center/nixos-appstream-data.nix

This will be overriden by any package that is named `set` that could be added in the future. Try to make it something that makes it obvious it is a config option.
