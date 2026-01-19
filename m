From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] treewide: remove superfluous pythonOlder "3.10"
Date: Mon, 19 Jan 2026 17:15:33 +0000
Message-ID: <481668.rc2705590055@nixpkgs.nixlore.dev>
In-Reply-To: <481668.rc2705554093@nixpkgs.nixlore.dev>
References: <481668@nixpkgs.nixlore.dev> <481668.rc2705554093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481668#discussion_r2705590055
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/bin/default.nix b/pkgs/development/python-modules/torch/bin/default.nix
> @@ -44,7 +43,7 @@ buildPythonPackage {
>  
>    format = "wheel";
>  
> -  disabled = (pythonOlder "3.10") || (pythonAtLeast "3.15");

> why should we keep the `pythonOlder`, could you explain it in more detail?

I don't want to keep it but we'll have to add it back when there are no longer wheels for 3.10. That's why I'm suggesting a more robust solution.
