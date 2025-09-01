From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: busybox: user permission issue
Date: Mon, 01 Sep 2025 15:31:12 +0000
Message-ID: <439160.c3242751374@nixpkgs.nixlore.dev>
In-Reply-To: <439160@nixpkgs.nixlore.dev>
References: <439160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439160#issuecomment-3242751374
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a bug. Looks like you'll have to set up `security.wrappers` if you want regular users to be able to use these tools.

See https://github.com/NixOS/nixpkgs/blob/6c08129da7782d6e54729bc4b7c457e5e4f6e1ee/nixos/tests/wrappers.nix for reference.
