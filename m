From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.0.25 -> 1.0.35 (built from source)
Date: Thu, 06 Nov 2025 13:44:28 +0000
Message-ID: <457816.rc2499018913@nixpkgs.nixlore.dev>
In-Reply-To: <457816.patch.061ef6f35d31@nixpkgs.nixlore.dev>
References: <457816@nixpkgs.nixlore.dev> <457816.patch.061ef6f35d31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457816#discussion_r2499018913
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/hashes.json b/pkgs/by-name/op/opencode/hashes.json
> @@ -0,0 +1,8 @@
> +{
> +  "node_modules": {
> +    "aarch64-linux": "",
> +    "x86_64-linux": "",

```suggestion
    "aarch64-linux": "sha256-nNzDvqsFLJdZYDjvuYAcohnGnqNiGiS1mI9zAeKPr/U=",
    "x86_64-linux": "sha256-rrW97K4eNtW3gGxu49BdzL6p8/goHBi3IT6z0IcQY0A=",
```
Here you go!
