From: "grandjeanlab" <grandjeanlab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octobot-bin: init at 2.1.1
Date: Wed, 08 Apr 2026 08:40:53 +0000
Message-ID: <507545.rc3050163971@nixpkgs.nixlore.dev>
In-Reply-To: <507545.rc3049476603@nixpkgs.nixlore.dev>
References: <507545@nixpkgs.nixlore.dev> <507545.rc3049476603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507545#discussion_r3050163971
X-GitHub-Login: grandjeanlab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octobot-bin/package.nix b/pkgs/by-name/oc/octobot-bin/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    sha256 = archConfig.sha256;
> +  };
> +
> +  dontUnpack = true;
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +  ];

all done. all seems to build. thanks for the updated code. i didnt know about stdenvNoCC. good to know from now on!
