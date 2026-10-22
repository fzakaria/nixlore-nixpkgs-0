From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init phrog package and displayManager module
Date: Thu, 22 Oct 2026 19:21:54 +0000
Message-ID: <558022.rc4352555087@nixpkgs.nixlore.dev>
In-Reply-To: <558022.patch.b66898c24b18@nixpkgs.nixlore.dev>
References: <558022@nixpkgs.nixlore.dev> <558022.patch.b66898c24b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558022#discussion_r4352555087
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/phrog.nix b/nixos/tests/phrog.nix
> @@ -0,0 +1,45 @@
> [...]
> +  name = "phrog";
> +  meta = with lib.maintainers; {
> +    maintainers = [
> +      marcusramberg
> +    ];
> +  };
> +
> +  nodes.machine = _: {

```suggestion
  nodes.machine = {
```
Not sure if this is better or worse but it's shorter. What do you think?
