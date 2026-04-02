From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Thu, 02 Apr 2026 05:57:04 +0000
Message-ID: <503451.rc3026057277@nixpkgs.nixlore.dev>
In-Reply-To: <503451.patch.26c079a21eaa@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.patch.26c079a21eaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r3026057277
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

This should be `bitwig-studio = bitwig-studio6;` instead.  Make a new commit: `bitwig-studio: bitwig-studio5 -> bitwig-studio6`.
