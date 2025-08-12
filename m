From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maestral-gui: v1.9.4 thinks it is v1.9.3 and wants to update
Date: Tue, 12 Aug 2025 09:42:29 +0000
Message-ID: <433048.c3178584175@nixpkgs.nixlore.dev>
In-Reply-To: <433048@nixpkgs.nixlore.dev>
References: <433048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433048#issuecomment-3178584175
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, weird. I've never had that issue before, but then again, I have "Check for updates" set to "Never" anyway and I start maestral via another script.

My guess is that there's an outdated autostart `.desktop` file that points to an old maestral in the nix store. Could you try toggling the "Start Maestral on login" checkbox off and on again?
