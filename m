From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] factor: deploy script reports its path (fixes 0.101 compat) + setting 0.101 as the default
Date: Fri, 05 Jun 2026 05:40:36 +0000
Message-ID: <527945.rc3360611587@nixpkgs.nixlore.dev>
In-Reply-To: <527945.patch.3678d107b74d@nixpkgs.nixlore.dev>
References: <527945@nixpkgs.nixlore.dev> <527945.patch.3678d107b74d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527945#discussion_r3360611587
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/test/hello-world/extra/hello/hello.factor b/pkgs/development/compilers/factor-lang/test/hello-world/extra/hello/hello.factor
> @@ -0,0 +1,7 @@
> +! SPDX-License-Identifier: 0BSD
> +USING: definitions.icons io namespaces sequences ;

icons added to trigger copying resources (which has potentially triggered a permissions bug)
