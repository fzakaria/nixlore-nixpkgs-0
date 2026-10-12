From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musescore: Unable to find ffmpeg install directory
Date: Mon, 12 Oct 2026 08:47:51 +0000
Message-ID: <573042.c6120871105@nixpkgs.nixlore.dev>
In-Reply-To: <573042@nixpkgs.nixlore.dev>
References: <573042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573042#issuecomment-6120871105
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system, musescore 4.7.4:

https://github.com/user-attachments/assets/8dccc214-de4d-4029-aac9-c7b80a591884

The nixpkgs version you reported in the issue description, is a7868a727837f3c09cee2ce0ca671c76b1589fed, which has:

https://github.com/NixOS/nixpkgs/blob/a7868a727837f3c09cee2ce0ca671c76b1589fed/pkgs/by-name/mu/musescore/package.nix#L153-L160

Could you check again with the latest nixpkgs? Or better, with:

- https://github.com/NixOS/nixpkgs/pull/573114
