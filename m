From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kanidm_1_7: init at 1.7.1
Date: Thu, 07 Aug 2025 17:57:26 +0000
Message-ID: <430205.rc2261062004@nixpkgs.nixlore.dev>
In-Reply-To: <430205.rc2258485958@nixpkgs.nixlore.dev>
References: <430205@nixpkgs.nixlore.dev> <430205.rc2258485958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430205#discussion_r2261062004
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -765,8 +765,18 @@ in
> [...]
> +      _module.args = { inherit kanidmVersion; };
> +    };
> +  kanidm-provisioning =
> +    kanidmVersion:
> +    runTest {
> +      imports = [ ./kanidm-provisioning.nix ];
> +      _module.args = { inherit kanidmVersion; };
> +    };

Would you be fine if I open a PR with my patch for this? :)
