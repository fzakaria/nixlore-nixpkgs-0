From: "Srylax" <Srylax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: add pkcs11 option for smartcard/TPM EAP-TLS
Date: Wed, 02 Sep 2026 09:06:17 +0000
Message-ID: <550650.c5507165939@nixpkgs.nixlore.dev>
In-Reply-To: <550650@nixpkgs.nixlore.dev>
References: <550650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550650#issuecomment-5507165939
X-GitHub-Login: Srylax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this with smallsteps `step-agent `. Works perfectly with `networking.wireless.enableHardening = false;`.
I could not get it to work with the hardening but this is probably a fault of the smallstep module. Thank you for your work!
