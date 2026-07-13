From: "bramd" <bramd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BRLTTY: missing Polkit support prevents Orca from using BRLAPI
Date: Mon, 13 Jul 2026 17:31:01 +0000
Message-ID: <540757.c4960774311@nixpkgs.nixlore.dev>
In-Reply-To: <540757@nixpkgs.nixlore.dev>
References: <540757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540757#issuecomment-4960774311
X-GitHub-Login: bramd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pancaek Thanks for reporting this. I tried a desktop setup in a VM some time ago but wasn't really successful setting this up. I mainly use Linux on servers and have BRLTTY installed to have local console access if needed. If I remember correctly, BRLTTY was indeed not working, but I had also issues with audio so I quickly gave up doing this.

I'm willing to add `polkit` as a `buildInput` or review a PR that does so. But would prefer to test this myself to ensure it works as intended. Could you suggest a minimal configuration to get a working graphical session with Orca with speech and braille output and preferably an accessible login prompt as well? Then I could spin that up on some spare hardware or a VM and give it a try.
