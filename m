From: "iWisp360" <iWisp360@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harmonoid: 0.3.10 -> 0.3.21
Date: Sat, 24 Jan 2026 16:13:04 +0000
Message-ID: <482745.c3794939728@nixpkgs.nixlore.dev>
In-Reply-To: <482745@nixpkgs.nixlore.dev>
References: <482745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482745#issuecomment-3794939728
X-GitHub-Login: iWisp360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this to be expected? Do I need to enable aarch64 emulation or something of the sort?

Yes, you gotta put boot.binfmt.emulatedSystems = [ "aarch64-linux" ]; on your configuration.nix for it to work. I'm actually trying to build the same packages for both archs to see if there is an error.
