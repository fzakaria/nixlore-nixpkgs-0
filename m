From: "gian-reto" <gian-reto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Mon, 18 May 2026 18:01:34 +0000
Message-ID: <498572.c4480437416@nixpkgs.nixlore.dev>
In-Reply-To: <498572@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#issuecomment-4480437416
X-GitHub-Login: gian-reto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW I've been daily driving https://github.com/penal-colony/helium-nix for the past 5 days without issues 👍🏽

Yeah same, I have been using it for several weeks without any issues, both on x64 and aarch64. I did have to add a temporary fix for the desktop entry issue I described in a previous comment (broken icon), so currently I'm just suppressing the desktop entry contained in the package, and simply write a custom one based on the one fetched from the upstream `imputnet/helium-linux` repo, see here: https://github.com/gian-reto/nix-config/blob/8fe30d2d7945fb0eedc576d581a9f61094315c0c/modules/features/helium.nix#L222-L231
