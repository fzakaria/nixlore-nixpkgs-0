From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.psutil_7_1: init at 7.1.2, home-assistant: pin psutil to 7.1.2 for systemmonitor
Date: Thu, 02 Apr 2026 20:13:22 +0000
Message-ID: <505924.rc3030119817@nixpkgs.nixlore.dev>
In-Reply-To: <505924.patch.1c66dc1e45b9@nixpkgs.nixlore.dev>
References: <505924@nixpkgs.nixlore.dev> <505924.patch.1c66dc1e45b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505924#discussion_r3030119817
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psutil/7_1.nix b/pkgs/development/python-modules/psutil/7_1.nix
> @@ -0,0 +1,70 @@
> [...]
> +  pythonImportsCheck = [ "psutil" ];
> +
> +  meta = {
> +    description = "Process and system utilization information interface";
> +    homepage = "https://github.com/giampaolo/psutil";
> +    changelog = "https://github.com/giampaolo/psutil/blob/${src.tag}/HISTORY.rst";
> +    license = lib.licenses.bsd3;
> +    maintainers = [ ];

This should be yourself.
