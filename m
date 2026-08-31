From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-if-email-exists: init at 0.11.7
Date: Mon, 31 Aug 2026 13:43:04 +0000
Message-ID: <558032.rc3894993064@nixpkgs.nixlore.dev>
In-Reply-To: <558032.rc3891427924@nixpkgs.nixlore.dev>
References: <558032@nixpkgs.nixlore.dev> <558032.rc3891427924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558032#discussion_r3894993064
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/check-if-email-exists/package.nix b/pkgs/by-name/ch/check-if-email-exists/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  env.OPENSSL_NO_VENDOR = 1;
> +
> +  checkFlags = [
> +    "--skip=smtp::tests::should_timeout"
> +    "--skip=tests::test_input_foo_bar_baz"
> +  ];
> +

  Fair — and nicely put. I hadn't read that section; that's on me.

  Disclosure: my comments on this PR were drafted with LLM assistance (Claude,
  via Claude Code). The work behind them wasn't automated and I'm accountable
  for it — I built locally on x86_64-linux, the 0.11.6/0.11.7 discrepancy came
  from reading `cli/Cargo.toml` at the v0.11.7 tag, and I rebuilt after your
  force-push before saying the hook passes. But the policy asks for that to be
  disclosed in the comments themselves, and it wasn't.

  Disclosing on review comments from here on. Happy to have these hidden if
  you'd rather.
