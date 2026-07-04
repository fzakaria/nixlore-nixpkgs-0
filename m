From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Sat, 04 Jul 2026 09:41:48 +0000
Message-ID: <515744.c4881499974@nixpkgs.nixlore.dev>
In-Reply-To: <515744@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#issuecomment-4881499974
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only just noticed that you did the commits task per task which is normally fine but in nixpkgs we do them per commit. So it is probably the best if you reset all things and commit the packages in the order they are needed and can build one by one with each an init commit.
