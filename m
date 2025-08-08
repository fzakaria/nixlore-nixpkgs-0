From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flytectl: init at 0.9.8
Date: Fri, 08 Aug 2025 17:38:51 +0000
Message-ID: <432031.rc2263657367@nixpkgs.nixlore.dev>
In-Reply-To: <432031.rc2263651207@nixpkgs.nixlore.dev>
References: <432031@nixpkgs.nixlore.dev> <432031.rc2263651207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432031#discussion_r2263657367
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flytectl/package.nix b/pkgs/by-name/fl/flytectl/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  passthru.tests.version = testers.testVersion {
> +    package = flytectl;
> +    command = "flytectl version";
> +    version = "v${version}";
> +  };
> +
> +  meta = {
> +    description = "A command-line interface for Flyte, a cloud-native workflow orchestration platform";

> starting with "[Package name] is a/an..."

except not containing those words ofc
