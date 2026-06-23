From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Tue, 23 Jun 2026 17:53:46 +0000
Message-ID: <530138.rc3461819721@nixpkgs.nixlore.dev>
In-Reply-To: <530138.rc3456541148@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev> <530138.rc3456541148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#discussion_r3461819721
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ProtonDriveApps";
> +    repo = "sdk";
> +    tag = "cli/v${finalAttrs.version}";

Opened an issue last night, today they've mutated the tags again, and now they contain code! 0.4.6 now points to e3d666b3395aa140b7629d8fdc46a8990c044c45, which... [has code](https://github.com/ProtonDriveApps/sdk/tree/e3d666b3395aa140b7629d8fdc46a8990c044c45/js/cli) :open_mouth:.
