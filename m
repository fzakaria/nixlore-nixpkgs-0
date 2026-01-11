From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen-vlsi: init at 1.5.314
Date: Sun, 11 Jan 2026 16:57:05 +0000
Message-ID: <477797.c3735036785@nixpkgs.nixlore.dev>
In-Reply-To: <477797@nixpkgs.nixlore.dev>
References: <477797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477797#issuecomment-3735036785
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it's a matter of wrapping. You should try using `patchShebangs` instead: https://nixos.org/manual/nixpkgs/unstable/#patch-shebangs.sh

I tried various variations of `patchShebangs`; nothing worked. EDA tools are notorious for their _creative_ Makefiles.
I opted for a sed script instead. Are you ok with that @GaetanLepage?
