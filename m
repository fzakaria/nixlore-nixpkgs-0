From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.accelerate: replace `cudatookit`, enable structuredAttrs
Date: Wed, 26 Aug 2026 05:07:44 +0000
Message-ID: <540127.c5420871997@nixpkgs.nixlore.dev>
In-Reply-To: <540127@nixpkgs.nixlore.dev>
References: <540127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540127#issuecomment-5420871997
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is safe. From `nix store make-content-addressed`:
```
# pre
rewrote '/nix/store/6bwmmic0c4hasnsqxam50ay805nqqzfs-python3.14-accelerate-1.13.0' to '/nix/store/hqivf2l6k2ca3g3n228qdyl5rfl730bb-python3.14-accelerate-1.13.0'
# post
rewrote '/nix/store/hgl9hbl2brnm2dl7vp6r6jkck5xlqghv-python3.14-accelerate-1.13.0' to '/nix/store/hqivf2l6k2ca3g3n228qdyl5rfl730bb-python3.14-accelerate-1.13.0'
```
CC @GaetanLepage
