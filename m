From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yaml-cpp: 0.8.0 -> 0.9.0
Date: Sun, 06 Sep 2026 19:03:44 +0000
Message-ID: <560590.c5561454360@nixpkgs.nixlore.dev>
In-Reply-To: <560590@nixpkgs.nixlore.dev>
References: <560590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560590#issuecomment-5561454360
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(trying my best to `nixpkgs-review` rn, but this gets pulled into too much stuff with big closures, so I'll run out of disk space soon.
Edit: nope, too large. switching to spot-testing…)

`starship-sf64`:

https://github.com/NixOS/nixpkgs/blob/c043004d1c6985732bcc1cbc5a9c9aecbbb4e0f0/pkgs/by-name/st/starship-sf64/package.nix#L99-L110
This can be dropped.

https://github.com/NixOS/nixpkgs/blob/c043004d1c6985732bcc1cbc5a9c9aecbbb4e0f0/pkgs/by-name/st/starship-sf64/package.nix#L143
And this changed to `yaml-cpp_src = srcOnly yaml-cpp;`
