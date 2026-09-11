From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.35.2 -> 5.4.1
Date: Fri, 11 Sep 2026 22:19:28 +0000
Message-ID: <539076.rc3993834856@nixpkgs.nixlore.dev>
In-Reply-To: <539076.patch.759c6381853a@nixpkgs.nixlore.dev>
References: <539076@nixpkgs.nixlore.dev> <539076.patch.759c6381853a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539076#discussion_r3993834856
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lego/package.nix b/pkgs/by-name/le/lego/package.nix

Introducing this patch now is a bit interesting. The problem with patches is that now they need to be reviewed on every package update, which can be quite tedious for packages which update frequently (and lego certainly does). Do you plan to upstream this? If so, can you link the PR here when you do?
