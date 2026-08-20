From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] netbox_4_6: init at 4.6.8
Date: Thu, 20 Aug 2026 06:57:23 +0000
Message-ID: <530025.c5352496489@nixpkgs.nixlore.dev>
In-Reply-To: <530025@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025#issuecomment-5352496489
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That gives me some choice when to upgrade major versions and not forced into it when I upgrade NixOS versions.

True, but any version of NetBox other than the latest one is unsupported. It doesn't feel good to keep unsupported versions of NetBox in Nixpkgs, and it leads to having to duplicate the whole NetBox plugins tree. If you want to choose an unsupported version of NetBox, you can still override the package in your configuration.

This reminds me that I missed something in my review (sorry): could you update the NetBox 4.5 package to mark it as EOL, as in the [NetBox 4.4 package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ne/netbox_4_4/package.nix#L126-L128)?
