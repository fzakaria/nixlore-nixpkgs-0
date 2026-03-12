From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-npm-deps: support file: scheme for dependencies
Date: Thu, 12 Mar 2026 15:06:38 +0000
Message-ID: <484423.rc2925323205@nixpkgs.nixlore.dev>
In-Reply-To: <484423.rc2922974894@nixpkgs.nixlore.dev>
References: <484423@nixpkgs.nixlore.dev> <484423.rc2922974894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484423#discussion_r2925323205
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/prefetch-npm-deps/src/parse/mod.rs b/pkgs/build-support/node/prefetch-npm-deps/src/parse/mod.rs
> @@ -46,7 +46,7 @@ pub fn lockfile(
>      {
>          let dir = match &pkg.specifics {
>              Specifics::Git { workdir } => workdir,
> -            Specifics::Registry { .. } => unimplemented!(),
> +            Specifics::Registry { .. } | Specifics::Local => unimplemented!(),

Not applicable anymore
