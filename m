From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen-vlsi: init at 1.5.314
Date: Sat, 10 Jan 2026 22:58:36 +0000
Message-ID: <477797.c3733649332@nixpkgs.nixlore.dev>
In-Reply-To: <477797@nixpkgs.nixlore.dev>
References: <477797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477797#issuecomment-3733649332
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I added wrapProgram. It should work now.

I don't think it's a matter of wrapping. You should try using `patchShebangs` instead: https://nixos.org/manual/nixpkgs/unstable/#patch-shebangs.sh
