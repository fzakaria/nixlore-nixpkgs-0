From: "ItsAzM8" <ItsAzM8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fixed nv-fabricmanager Build Phases
Date: Sat, 28 Feb 2026 11:14:20 +0000
Message-ID: <487858.c3977019034@nixpkgs.nixlore.dev>
In-Reply-To: <487858@nixpkgs.nixlore.dev>
References: <487858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487858#issuecomment-3977019034
X-GitHub-Login: ItsAzM8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar just realised I'd pasted the output of the comment instead of the command itself :facepalm:.

Command was `nix build --print-out-paths --no-link .#linuxPackages.nvidiaPackages.dc_570.passthru.fabricmanager` and then I ran `/nix/store/.../bin/nv-fabricmanager --help`
