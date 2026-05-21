From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-claude: init at 2.7.2
Date: Thu, 21 May 2026 03:04:51 +0000
Message-ID: <479428.rc3278398802@nixpkgs.nixlore.dev>
In-Reply-To: <479428.patch.8db9c2a5409e@nixpkgs.nixlore.dev>
References: <479428@nixpkgs.nixlore.dev> <479428.patch.8db9c2a5409e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479428#discussion_r3278398802
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-claude/package.nix b/pkgs/by-name/au/auto-claude/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/AndyMik90/Auto-Claude/releases/download/v${version}/Auto-Claude-${version}-linux-x86_64.AppImage";
> +    hash = "sha256-wI6jHRXnc2BcBEHzDDep5JJcpNLOFWzox4rWExBwUoA=";
> +  };
> +
> +  appimageContents = appimageTools.extractType2 { inherit pname version src; };
> +in
> +appimageTools.wrapType2 {

did you tried building from source?
