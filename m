From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gate: 0.53.0 -> 0.57.1
Date: Thu, 23 Oct 2025 18:36:30 +0000
Message-ID: <454966.rc2456678498@nixpkgs.nixlore.dev>
In-Reply-To: <454966.patch.dc12b5912482@nixpkgs.nixlore.dev>
References: <454966@nixpkgs.nixlore.dev> <454966.patch.dc12b5912482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454966#discussion_r2456678498
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gate/package.nix b/pkgs/by-name/ga/gate/package.nix
> @@ -15,16 +15,21 @@ buildGoModule {
> [...]
> +  vendorHash = "sha256-2ZRfvjIGUznHjn7KA20uzEpVbI7EByNUYu6xALJEUfo=";
>  
>    ldflags = [
>      "-s"
>      "-w"
>    ];
>  
> +  # this test requires network access, therefor it should not be run

```suggestion
  # this test requires network access, therefore it should not be run
```
typo my bad
