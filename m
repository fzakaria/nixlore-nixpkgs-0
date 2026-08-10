From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-tpm-agent: init
Date: Mon, 10 Aug 2026 17:49:34 +0000
Message-ID: <479909.rc3751984839@nixpkgs.nixlore.dev>
In-Reply-To: <479909.patch.09b7e96bfe18@nixpkgs.nixlore.dev>
References: <479909@nixpkgs.nixlore.dev> <479909.patch.09b7e96bfe18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479909#discussion_r3751984839
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1600,6 +1600,7 @@ in
>    squid = runTest ./squid.nix;
>    ssh-agent-auth = runTest ./ssh-agent-auth.nix;
>    ssh-audit = runTest ./ssh-audit.nix;
> +  ssh-tpm-agent = runTest ./ssh-tpm-agent;

```suggestion
  ssh-tpm-agent = runTest ./ssh-tpm-agent.nix;
```
