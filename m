From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swayfx-unwrapped: 0.5.3 -> 0.6, scenefx{,_0_4,_0_5}: drop 0.4, move to pkgs/by-name, make 0_5 an alias
Date: Tue, 11 Aug 2026 16:45:48 +0000
Message-ID: <549685.c5256113134@nixpkgs.nixlore.dev>
In-Reply-To: <549685@nixpkgs.nixlore.dev>
References: <549685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549685#issuecomment-5256113134
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only reason scenefx had both versions 0.4.1 and 0.5 was because `mango` used 0.5 while `swayfx`was using 0.4.1 (https://github.com/NixOS/nixpkgs/pull/539969). I guess we can remove scenefx 0.4.1 as only `swayfx` was dependent on it but now it switched to 0.5. @Swarsel may I know your opinion on this?
