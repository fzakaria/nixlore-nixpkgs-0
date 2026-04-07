From: "Valerie9686" <Valerie9686@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] simplyplural-cli: init at 0.1.1
Date: Tue, 07 Apr 2026 14:16:12 +0000
Message-ID: <499520.rc3045620903@nixpkgs.nixlore.dev>
In-Reply-To: <499520.rc3040380830@nixpkgs.nixlore.dev>
References: <499520@nixpkgs.nixlore.dev> <499520.rc3040380830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499520#discussion_r3045620903
X-GitHub-Login: Valerie9686
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplyplural-cli/package.nix b/pkgs/by-name/si/simplyplural-cli/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +python3Packages.buildPythonApplication {
> +  pname = "simplyplural-cli";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "SiteRelEnby";
> +    repo = "simplyplural-cli";
> +    rev = "v0.1.1";

I'm sorry but when I looked at this I saw this wouldn't work and it indeed doesn't.

https://github.com/NixOS/nixpkgs/actions/runs/24085999186/job/70259063421?pr=499520#step:11:390

am I misunderstanding the requested change?
