From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: powershell: crash on `sudo pwsh`, "Couldn't find a valid ICU package installed on the system"
Date: Mon, 20 Apr 2026 12:05:51 +0000
Message-ID: <510681.c4280522780@nixpkgs.nixlore.dev>
In-Reply-To: <510681@nixpkgs.nixlore.dev>
References: <510681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510681#issuecomment-4280522780
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If PowerShell prefers pwsh in `$out/share/powershell`, I guess we can rename `pwsh` to `.pwsh-wrapped` and make `pwsh` in both `$out/share/powershell` and `$out/bin` a wrapper for it?
