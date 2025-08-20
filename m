From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcamera: libcamera is not installed. Adding '/nix/store/src/ipa' to the IPA search path
Date: Wed, 20 Aug 2025 23:47:05 +0000
Message-ID: <435350.c3208469231@nixpkgs.nixlore.dev>
In-Reply-To: <435350@nixpkgs.nixlore.dev>
References: <435350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435350#issuecomment-3208469231
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't install libraries separately like that, you build apps with support for said library. Remove that config you mentioned.

Now, are you using pipewire? Please share your PW and WP config as well as any config related to your desktop environment.
