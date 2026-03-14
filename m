From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.radicle: Update documentation
Date: Sat, 14 Mar 2026 14:49:40 +0000
Message-ID: <498543.rc2935370564@nixpkgs.nixlore.dev>
In-Reply-To: <498543.patch.791d92c20f93@nixpkgs.nixlore.dev>
References: <498543@nixpkgs.nixlore.dev> <498543.patch.791d92c20f93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498543#discussion_r2935370564
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
> @@ -199,9 +214,19 @@ in
> [...]
> +          Settings with the same structure used in radicle's `config.json`.
> +
> +          Fro the overall configuration options, see <https://docs.rs/radicle/${crate-version}/radicle/profile/config/struct.Config.html>.
> +          For the "node" section, see <https://docs.rs/radicle/${crate-version}/radicle/node/config/struct.Config.html>.
> +          For the "web" section, see <https://docs.rs/radicle/${crate-version}/radicle/web/struct.Config.html>.
> +          For the "cli" section, see <https://docs.rs/radicle/${crate-version}/radicle/cli/struct.Config.html>.
> +
> +          Please note that setting names are *snake_case* in the rust documentaiton above, while the `config.json` requires *camelCase*.

I do not think that referring to the source here is a good idea. `rad config schema` is better because it cannot drift from what you have installed locally.
```suggestion
```
