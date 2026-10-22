From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init phrog package and displayManager module
Date: Thu, 22 Oct 2026 22:11:54 +0000
Message-ID: <558022.rc4354070339@nixpkgs.nixlore.dev>
In-Reply-To: <558022.rc4352541348@nixpkgs.nixlore.dev>
References: <558022@nixpkgs.nixlore.dev> <558022.rc4352541348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558022#discussion_r4354070339
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/phrog.nix b/nixos/tests/phrog.nix
> @@ -0,0 +1,45 @@
> [...]
> +      marcusramberg
> +    ];
> +  };
> +
> +  nodes.machine = _: {
> +    users.users.alice = {
> +      isNormalUser = true;
> +      description = "Alice Foobar";

https://github.com/user-attachments/assets/84f36cf6-b936-4c57-904b-898820ed0ddc
it's just copy-pasta but I don't mind removing it either :)
