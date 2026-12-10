From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playit: init at 2.1.0, nixos/playit: init module
Date: Thu, 10 Dec 2026 13:33:50 +0000
Message-ID: <587981.rc4873107712@nixpkgs.nixlore.dev>
In-Reply-To: <587981.rc4762578360@nixpkgs.nixlore.dev>
References: <587981@nixpkgs.nixlore.dev> <587981.rc4762578360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587981#discussion_r4873107712
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/playit.nix b/nixos/tests/playit.nix

The mock tests that secrets can be read and that `certs` folder is writable. I think it's better than nothing, but it can also be viewed as us testing systemd and not worth the maintenance. 
Let me know what you think.
