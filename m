From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats.plist: init
Date: Sun, 05 Oct 2025 13:27:34 +0000
Message-ID: <448839.rc2404485787@nixpkgs.nixlore.dev>
In-Reply-To: <448839.patch.948a89c96bdf@nixpkgs.nixlore.dev>
References: <448839@nixpkgs.nixlore.dev> <448839.patch.948a89c96bdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448839#discussion_r2404485787
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
> @@ -1005,4 +1005,51 @@ runBuildTests {
> [...]
> +      	<integer>10</integer>
> +      	<key>list</key>
> +      	<array>
> +      		<integer>1</integer>
> +      		<integer>2</integer>
> +      	</array>
> +      	<key>path</key>
> +      	<string>/Users/prince213/Projects/nixpkgs/pkgs/pkgs-lib/tests/testfile</string>

Is this correct? I thought the file would end up in the nix store. If this is really the case, I don't think this would work on anyone elses machine
