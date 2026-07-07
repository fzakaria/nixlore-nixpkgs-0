From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Tue, 07 Jul 2026 18:00:58 +0000
Message-ID: <515744.rc3538624317@nixpkgs.nixlore.dev>
In-Reply-To: <515744.patch.d7cb9ec9f170@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev> <515744.patch.d7cb9ec9f170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#discussion_r3538624317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix

The formatter complains about this file. Please adhere to it and put the format changes into each init commit. It is probably the best to rebase each commit with edit and then run nixfmt on this file and stage the changes.
