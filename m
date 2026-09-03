From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.typegist: init at 0.0.0
Date: Thu, 03 Sep 2026 03:25:08 +0000
Message-ID: <559346.c5519866257@nixpkgs.nixlore.dev>
In-Reply-To: <559346@nixpkgs.nixlore.dev>
References: <559346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559346#issuecomment-5519866257
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is bullshit in the CI… of course it can’t build on OCaml 5.4… that’s why it is marked OCaml 5.5

```console
$ nix-build -A ocaml-ng.ocamlPackages_5_5.typegist
/nix/store/gb52mmvvybdpv85nbajkinn70vg4x2c9-ocaml5.5.0-typegist-0.0.0
```

@ulrikstrid what do we do about this?
