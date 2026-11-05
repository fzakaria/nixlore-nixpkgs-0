From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Thu, 05 Nov 2026 16:57:17 +0000
Message-ID: <547171.c6663970465@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#issuecomment-6663970465
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd also like to use `vars` without NixOS. For devShells, containers, and so on. I think tight coupling to this beeing a NixOS module is a mistake.

As discussed in prior meetings, the CLI is not tied to the NixOS module. One can use whatever underlying shape they desire as long as the input schema is satisfied (i.e. as long at they write their own version of `jsonify.nix`).

As for secret sharing. I'm curious what the ideal solution would look like to you.
