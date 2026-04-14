From: "frantathefranta" <frantathefranta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rfc-reader: init at 0.11.2
Date: Tue, 14 Apr 2026 16:51:42 +0000
Message-ID: <507630.rc3081091751@nixpkgs.nixlore.dev>
In-Reply-To: <507630.rc3080524671@nixpkgs.nixlore.dev>
References: <507630@nixpkgs.nixlore.dev> <507630.rc3080524671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507630#discussion_r3081091751
X-GitHub-Login: frantathefranta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rf/rfc-reader/package.nix b/pkgs/by-name/rf/rfc-reader/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;
> +    # The version command triggers logging unconditionally, have to create a temp directory
> +    command = "HOME=$(mktemp -d) rfc_reader --version";
> +  };
> +
> +  meta = {
> +    description = "An RFC viewer with TUI";

Fixed now
