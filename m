From: "ciferkey" <ciferkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trailer: init at 1.9.0
Date: Thu, 17 Sep 2026 13:16:59 +0000
Message-ID: <564003.rc4037239849@nixpkgs.nixlore.dev>
In-Reply-To: <564003.rc4037005328@nixpkgs.nixlore.dev>
References: <564003@nixpkgs.nixlore.dev> <564003.rc4037005328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564003#discussion_r4037239849
X-GitHub-Login: ciferkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trailer/package.nix b/pkgs/by-name/tr/trailer/package.nix

Going to do this with one change, looks like I need `''${GITHUB_TOKEN:+-u`
