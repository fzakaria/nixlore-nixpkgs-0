From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: Fix FAPI directory permission setting
Date: Mon, 13 Oct 2025 02:58:25 +0000
Message-ID: <451523.c3395702459@nixpkgs.nixlore.dev>
In-Reply-To: <451523@nixpkgs.nixlore.dev>
References: <451523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451523#issuecomment-3395702459
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This issue breaks almost everything relying on systemd-tmpfiles. e.g. Avahi Daemon, libvirtd, PolicyKit, etc.~~

Cascade failure of above was caused by an unrelated systemd change. Ignore the statement above.
