From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-{tool,uefi-stub}: init at 1.2.0
Date: Tue, 08 Dec 2026 15:10:23 +0000
Message-ID: <496059.c7521279928@nixpkgs.nixlore.dev>
In-Reply-To: <496059@nixpkgs.nixlore.dev>
References: <496059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496059#issuecomment-7521279928
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @ThinkChaos for your kind patience and your endurance on this difficult PR. You have ended one heroic quest ;-).

Leftovers:

- Make cc-wrapper support `/`-style arguments and drop hacks to reroute to the right linker.
- Make `cargo-auditable` support `/`-style arguments.
- Analyze the situation of the PE32 hardening (NX, and more?) to survive classical memory vulnerabilities
