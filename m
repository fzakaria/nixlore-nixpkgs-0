From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] motus: init at 0.4.0
Date: Wed, 06 May 2026 23:02:27 +0000
Message-ID: <516408.rc3198029676@nixpkgs.nixlore.dev>
In-Reply-To: <516408@nixpkgs.nixlore.dev>
References: <516408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516408#discussion_r3198029676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/motus.nix b/nixos/modules/programs/motus.nix

I think this module is to simple. Anyone could just add the package to system package or users.users.<name>.packages. I think we should drop it unless it gets expanded with a settings option.
