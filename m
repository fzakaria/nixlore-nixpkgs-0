From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] bats.libraries: run tests, update bats-detik
Date: Fri, 18 Sep 2026 20:22:54 +0000
Message-ID: <564706.rc4050417673@nixpkgs.nixlore.dev>
In-Reply-To: <564706.patch.7ae571586284@nixpkgs.nixlore.dev>
References: <564706@nixpkgs.nixlore.dev> <564706.patch.7ae571586284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564706#discussion_r4050417673
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bats/libraries.nix b/pkgs/by-name/ba/bats/libraries.nix
> @@ -47,6 +56,21 @@
>        cp -r src "$out/share/bats/bats-file"
>        runHook postInstall
>      '';
> +    passthru.testPatch = ''

I don't love the split between test-related patching and the tests, but see comment on the test function for reflection on reason.
