From: "n1t3y" <n1t3y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xray: add extraSettingsFiles option
Date: Fri, 27 Nov 2026 12:52:01 +0000
Message-ID: <562600.rc4719602345@nixpkgs.nixlore.dev>
In-Reply-To: <562600.patch.5fe62cc2d98a@nixpkgs.nixlore.dev>
References: <562600@nixpkgs.nixlore.dev> <562600.patch.5fe62cc2d98a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562600#discussion_r4719602345
X-GitHub-Login: n1t3y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix

I would change the type of this option as well to unify extension detection logic, but it would introduce `format` and `tail` options (former changes behavior while latter doesn't make sense for this option), require changing line 61 (throwing on auto-detection failure) and would be out of the scope of current PR
