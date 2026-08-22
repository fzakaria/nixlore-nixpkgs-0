From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Sat, 22 Aug 2026 16:12:40 +0000
Message-ID: <547171.rc3836443770@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3821129887@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3821129887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3836443770
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/generate.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/generate.py
> @@ -0,0 +1,153 @@
> [...]
> +                    run_prompt(config, prompt, prompt_dir / prompt.name)
> +            else:
> +                print(f"- Skipping '{prompt.name}'")
> +
> +        for entry in order:
> +            in_dir = temp / "generators" / entry / "in"
> +            os.makedirs(in_dir)
> +

it would be the most minimal PR, everyone could agree to.
