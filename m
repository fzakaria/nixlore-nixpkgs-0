From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Wed, 23 Sep 2026 07:30:37 +0000
Message-ID: <535319.rc4080042953@nixpkgs.nixlore.dev>
In-Reply-To: <535319.rc4079568896@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.rc4079568896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r4080042953
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec/doc.md b/nixos/modules/services/security/crowdsec/doc.md
> @@ -0,0 +1,10 @@
> +# How to reset `data` and `etc` directories

Ok, found a workaround for the `nix` problem by simply creating a `nix-shell -p nix` :P
However, I don't understand the second argument for `redirects add-content`. What should `<path>` be? The source file where the `<identifier>` is? The destination file where the final generated doc will be (where is it)?
It says that it's often `index.html` but the only `index.html` I could find with `fd` is `nixos/tests/kiwix-serve/html/index.html`. :/
