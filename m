From: "kenshineto" <kenshineto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Broken EAP-TLS though wpa_supplicant
Date: Sun, 25 Jan 2026 01:13:42 +0000
Message-ID: <480355.c3795792116@nixpkgs.nixlore.dev>
In-Reply-To: <480355@nixpkgs.nixlore.dev>
References: <480355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3795792116
X-GitHub-Login: kenshineto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah @rnhmjoj most scripts by universities all place the certs in the users home directory, as really there would be no normal reason to put them elsewhere. And universities will certainly not make an exception for NixOS, that I know.

I problem I have with the hardening is that it is actively breaking hundreds of nixos systems. There are at least 10 people at my university that I personally know who have had issues, and there are many universities.

Its fine and all to document this, but I really think this NEEDS TO BE opt-in. It is breaking peoples system. This is not okay. It may be fine to tell a developer how to fix this, but this will NOT work for normal users.
