From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turingplus: init at 6.2.1, opentxl: init at 11.3.7
Date: Mon, 29 Sep 2025 15:28:37 +0000
Message-ID: <446211.c3347651890@nixpkgs.nixlore.dev>
In-Reply-To: <446211@nixpkgs.nixlore.dev>
References: <446211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446211#issuecomment-3347651890
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set the target platform back to `x86_64-linux` only, since it wouldn't build on anything else. (To be expected since the bootstrapping binaries are x86_64 ELFs and require FHS to work properly)
