From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clr-loader: 0.2.7.post0 -> 0.2.10
Date: Sat, 14 Feb 2026 15:12:48 +0000
Message-ID: <490215.rc2807573008@nixpkgs.nixlore.dev>
In-Reply-To: <490215.patch.26266250f626@nixpkgs.nixlore.dev>
References: <490215@nixpkgs.nixlore.dev> <490215.patch.26266250f626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490215#discussion_r2807573008
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clr-loader/deps.json b/pkgs/development/python-modules/clr-loader/deps.json
> @@ -1,4 +1,74 @@
>  [
> +  {
> +    "pname": "Microsoft.AspNetCore.App.Ref",

I think it should be finding these from buildInputs.  Ideally we don't want versioned SDK dependencies in here.
