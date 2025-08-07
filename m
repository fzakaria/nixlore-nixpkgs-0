From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sing-box: 1.11.15 -> 1.12.3, nixos/sing-box: add user and group, nixosTests.sing-box: migrate config
Date: Thu, 07 Aug 2025 06:07:31 +0000
Message-ID: <430835.rc2259175876@nixpkgs.nixlore.dev>
In-Reply-To: <430835.patch.5bcb1aca6fbb@nixpkgs.nixlore.dev>
References: <430835@nixpkgs.nixlore.dev> <430835.patch.5bcb1aca6fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430835#discussion_r2259175876
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -99,6 +99,9 @@
>  - The non-LTS Forgejo package (`forgejo`) has been updated to 12.0.0. This release contains breaking changes, see the [release blog post](https://forgejo.org/2025-07-release-v12-0/)
>    for all the details and how to ensure smooth upgrades.
>  
> +- `sing-box` has been updated to 1.12.10, which includes a number of breaking changes, old configurations may need updating or they will cause the tool to fail to run.

```suggestion
- `sing-box` has been updated to 1.12.0, which includes a number of breaking changes, old configurations may need updating or they will cause the tool to fail to run.
```
