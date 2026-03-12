From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: document systemd-nspawn test containers
Date: Thu, 12 Mar 2026 02:27:36 +0000
Message-ID: <479968.rc2921904435@nixpkgs.nixlore.dev>
In-Reply-To: <479968.patch.4e91a4a0f3cf@nixpkgs.nixlore.dev>
References: <479968@nixpkgs.nixlore.dev> <479968.patch.4e91a4a0f3cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479968#discussion_r2921904435
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
> @@ -30,7 +41,7 @@ back into the test driver command line upon its completion. This allows
>  you to inspect the state of the VMs after the test (e.g. to debug the
>  test script).
>  
> -## Shell access in interactive mode {#sec-nixos-test-shell-access}
> +## Shell access to VMs in interactive mode {#sec-nixos-test-shell-access}

while `shell_interact` may be specific to VMs, use of `socat` appears relevant with nspawn containers now as well.
it would be good to make sure that the documentation reflects that.
