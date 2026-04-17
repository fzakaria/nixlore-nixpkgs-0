From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: powershell: crash on `sudo pwsh`, "Couldn't find a valid ICU package installed on the system"
Date: Fri, 17 Apr 2026 15:50:29 +0000
Message-ID: <510681.c4269440875@nixpkgs.nixlore.dev>
In-Reply-To: <510681@nixpkgs.nixlore.dev>
References: <510681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510681#issuecomment-4269440875
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't been able to reproduce the issue yet. What puzzles me is that ICU should already be wrapped in `${powershell}/bin/pwsh`:

https://github.com/NixOS/nixpkgs/blob/3e73265ba7d6f615477628fff4607c27e65020b1/pkgs/by-name/po/powershell/package.nix#L77-L78

so I don't see immediately where the issue could be coming from...
