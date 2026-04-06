From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradient: init at 2.0.0, gradient-cli: init at 2.0.0, nixos/gradient: init module
Date: Mon, 06 Apr 2026 12:44:12 +0000
Message-ID: <506976.rc3039495152@nixpkgs.nixlore.dev>
In-Reply-To: <506976.patch.fc57f2fb5111@nixpkgs.nixlore.dev>
References: <506976@nixpkgs.nixlore.dev> <506976.patch.fc57f2fb5111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506976#discussion_r3039495152
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -510,6 +510,7 @@
>    ./services/continuous-integration/gitlab-runner/runner.nix
>    ./services/continuous-integration/gocd-agent/default.nix
>    ./services/continuous-integration/gocd-server/default.nix
> +  ./services/continuous-integration/gradient/default.nix

```suggestion
  ./services/continuous-integration/gradient/default.nix
  ./services/continuous-integration/gradient/state.nix
```
