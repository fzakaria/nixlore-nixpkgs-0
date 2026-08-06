From: "kmdtaufik" <kmdtaufik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openclaude: init at 0.27.0, maintainers: add kmdtaufik
Date: Thu, 06 Aug 2026 13:52:25 +0000
Message-ID: <549616.rc3729347060@nixpkgs.nixlore.dev>
In-Reply-To: <549616.rc3728282047@nixpkgs.nixlore.dev>
References: <549616@nixpkgs.nixlore.dev> <549616.rc3728282047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549616#discussion_r3729347060
X-GitHub-Login: kmdtaufik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openclaude/package.nix b/pkgs/by-name/op/openclaude/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "openclaude";
> +  version = "0.27.0";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Gitlawb";
> +    repo = "openclaude";
> +    rev = "63fda83d5578ddcc251eefa0c6800a85913895b5";

Ohh, that was a mistake on my part. Forgot to change the rev to tag after the initial structure was made.
I'll push fix now
