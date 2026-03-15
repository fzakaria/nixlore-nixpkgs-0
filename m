From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.radicle: Update documentation
Date: Sun, 15 Mar 2026 14:40:17 +0000
Message-ID: <498543.rc2936824679@nixpkgs.nixlore.dev>
In-Reply-To: <498543.rc2935370564@nixpkgs.nixlore.dev>
References: <498543@nixpkgs.nixlore.dev> <498543.rc2935370564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498543#discussion_r2936824679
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

> For [R]adicle however there seem to be no documentation (no _viably friendly_ documentation: most people will just say "nope - not for me" if presented with a command that prints a json schema)

Well, these people probably do not understand what to do with a JSON Schema. Many editors can ingest them to enable automatic completion and hints (see for example [VS Code](https://code.visualstudio.com/docs/languages/json#_json-schemas-and-settings)). There also are various tools on the web ranging from [visualization](https://navneethg.github.io/jsonschemaviewer/) to [code generation](https://transform.tools/json-to-typescript). And you mention another nice example of what can be built on top of a JSON Schema.

We chose this representation for its versatility and since it is (one of) the de-facto standards to describe the shape of JSON, which is exactly what we need to do here.

Your suggestion of having us publish such docs if of course good and warranted. We did lay the groundwork for it with JSON Schema output but did not carry through to publish HTML. However, I don't think that Nixpkgs is the right forum to discuss this. I would like to invite you to discuss on Radicle itself (https://app.radicle.xyz/nodes/seed.radicle.xyz/rad:z3gqcJUoA1n9HaHKufZs5FCSGazv5/issues or https://radicle.zulipchat.com) or even better start contributing (https://app.radicle.xyz/nodes/seed.radicle.xyz/rad%3Az371PVmDHdjJucejRoRYJcDEvD5pp/patches).
