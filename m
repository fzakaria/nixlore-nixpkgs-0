From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcamera: libcamera is not installed. Adding '/nix/store/src/ipa' to the IPA search path
Date: Sat, 23 Aug 2025 18:48:19 +0000
Message-ID: <435350.c3217254248@nixpkgs.nixlore.dev>
In-Reply-To: <435350@nixpkgs.nixlore.dev>
References: <435350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435350#issuecomment-3217254248
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@eclairevoyant](https://github.com/eclairevoyant) isnt libcamera a dynamically linked library WP is linking to?

That's a misunderstanding of how NixOS works - adding libraries to `environment.systemPackags` does not make them available for linkage by programs that would use them. (That would go against the entire reason that nix and NixOS exist.)

Config looks normal. Out of curiosity, did you ever get this device working on another Linux distro?
