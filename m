From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: use vhost-device-vsock for SSH backdoor
Date: Wed, 15 Apr 2026 13:43:35 +0000
Message-ID: <453305.rc3086911433@nixpkgs.nixlore.dev>
In-Reply-To: <453305.rc3079055659@nixpkgs.nixlore.dev>
References: <453305@nixpkgs.nixlore.dev> <453305.rc3079055659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453305#discussion_r3086911433
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -515,16 +515,16 @@ with SSH over vsock:
>  bash# ssh -F ./ssh_config vsock/3
>  ```
>  
> -For the AF_VSOCK feature to work, `/dev/vhost-vsock` is needed in the sandbox
> -which can be done with e.g.
> +This will halt the test execution on a test-failure and print instructions
> +on how to enter the sandbox shell of the VM test. Inside, one can log into
> +e.g. `machine` with

I wonder if I just managed to mess up the rebase and that's why duplicated information is in here. Fixing.
