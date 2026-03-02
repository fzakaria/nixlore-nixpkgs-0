From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.smllib: init at 1.7
Date: Mon, 02 Mar 2026 22:09:05 +0000
Message-ID: <490880.rc2874911940@nixpkgs.nixlore.dev>
In-Reply-To: <490880.patch.6fcf6f4cb992@nixpkgs.nixlore.dev>
References: <490880@nixpkgs.nixlore.dev> <490880.patch.6fcf6f4cb992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490880#discussion_r2874911940
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smllib/default.nix b/pkgs/development/python-modules/smllib/default.nix

Why do you think this module will only work for linux?
If you think it should work for more, simply leave this line off and automagically this value will be set to all platforms your python interpreter supports.
