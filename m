From: "cakeforcat" <cakeforcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksa: init at 2026.5.7.4397
Date: Tue, 07 Jul 2026 13:07:59 +0000
Message-ID: <492242.rc3536676110@nixpkgs.nixlore.dev>
In-Reply-To: <492242.patch.670a36178e0a@nixpkgs.nixlore.dev>
References: <492242@nixpkgs.nixlore.dev> <492242.patch.670a36178e0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492242#discussion_r3536676110
X-GitHub-Login: cakeforcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/ksa/package.nix b/pkgs/by-name/ks/ksa/package.nix

it is no longer possible to fetch automatically, unless someone mirrors or figures out a way to bypass awhoo's cdn then the last resort option is requireFile. Here's the src hash for the latest version
```
  version = "2026.7.3.4826"; # Bump to update
  pname = "ksa";
  src = requireFile {
    name = "setup_ksa_v${finalAttrs.version}.tar.gz";
    url = "https://ahwoo.com/app/100000/kitten-space-agency";
    sha256 = "16zb5nfg45j526nd6w1887lv6ssmlk9q7jr9pmshzaya7slv284v";
  };
```
