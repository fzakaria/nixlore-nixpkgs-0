From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] netbox: 4.6.8 -> 4.7.1
Date: Sat, 26 Sep 2026 17:07:04 +0000
Message-ID: <563496.rc4112092192@nixpkgs.nixlore.dev>
In-Reply-To: <563496.rc4109401224@nixpkgs.nixlore.dev>
References: <563496@nixpkgs.nixlore.dev> <563496.rc4109401224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563496#discussion_r4112092192
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-pgware/default.nix b/pkgs/development/python-modules/django-pgware/default.nix

Unfortunately, according to the [`README.md`](https://github.com/Xof/django-pgware/) and the [`ARCHITECTURE.md`](https://github.com/Xof/django-pgware/blob/main/ARCHITECTURE.md) file, the tests require a live Postgresql instance. Not sure this can be done simply.
