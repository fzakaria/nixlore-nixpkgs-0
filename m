From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deep-ep: remove eval-time warning
Date: Thu, 16 Apr 2026 14:00:14 +0000
Message-ID: <510375.rc3093745627@nixpkgs.nixlore.dev>
In-Reply-To: <510375.rc3093689178@nixpkgs.nixlore.dev>
References: <510375@nixpkgs.nixlore.dev> <510375.rc3093689178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510375#discussion_r3093745627
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deep-ep/default.nix b/pkgs/development/python-modules/deep-ep/default.nix

Also, we don't want the evaluation to fail. We simply want to emit a warning.
