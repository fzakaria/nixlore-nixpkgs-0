From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pretix.plugins.oidc: init at 2.3.1
Date: Wed, 17 Dec 2025 17:47:25 +0000
Message-ID: <471698.c3666485685@nixpkgs.nixlore.dev>
In-Reply-To: <471698@nixpkgs.nixlore.dev>
References: <471698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471698#issuecomment-3666485685
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Acknowledged. At present, this dependency appears to be used exclusively by [python313Packages.rucio](https://github.com/NixOS/nixpkgs/blob/ca80a63a10a303723f91f0907caf8a71e873dace/pkgs/development/python-modules/rucio/default.nix#L22). The corresponding pull request was merged despite the library’s known unmaintained status.
In case this issue is considered blocking, I am prepared to close the pull request and instead maintain the necessary changes downstream as an out-of-tree patch tailored to my specific use case.
