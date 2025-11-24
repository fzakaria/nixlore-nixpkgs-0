From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic-comp: crash durring startup
Date: Mon, 24 Nov 2025 05:51:33 +0000
Message-ID: <464392.c3569025905@nixpkgs.nixlore.dev>
In-Reply-To: <464392@nixpkgs.nixlore.dev>
References: <464392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464392#issuecomment-3569025905
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you provide more information about your hardware? Specifically your GPU, since the crash is related to libegl.
Please also specify any NixOS configuration options that you may have "overridden" to be different than the values specified in the [cosmic](https://github.com/NixOS/nixpkgs/blob/fdf261415571131a533382b99995bb13036d37d8/nixos/modules/services/desktop-managers/cosmic.nix#L70-L195) module.
