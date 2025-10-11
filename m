From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tt-burnin: init at 0.2.4
Date: Sat, 11 Oct 2025 08:01:41 +0000
Message-ID: <444750.rc2422582300@nixpkgs.nixlore.dev>
In-Reply-To: <444750.r3326797087@nixpkgs.nixlore.dev>
References: <444750@nixpkgs.nixlore.dev> <444750.r3326797087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444750#discussion_r2422582300
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tt-burnin/default.nix b/pkgs/development/python-modules/tt-burnin/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  dependencies = [
> +    pyluwen
> +    tt-tools-common
> +    jsons
> +  ];
> +
> +  meta = {
> +    description = "Command line utility to run a high power consumption workload on TT devices.";

```suggestion
    description = "Command line utility to run a high power consumption workload on TT devices";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
