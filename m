From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-color-output: 2.6.1 -> 3.0.1
Date: Mon, 16 Feb 2026 14:50:35 +0000
Message-ID: <490975.rc2812799803@nixpkgs.nixlore.dev>
In-Reply-To: <490975.patch.bc02bf2f21e8@nixpkgs.nixlore.dev>
References: <490975@nixpkgs.nixlore.dev> <490975.patch.bc02bf2f21e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490975#discussion_r2812799803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -131,6 +131,8 @@
>    retained for packages that have not completed migration. `asio_1_10` has been removed as no packages depend on it anymore.
>    `asio` also no longer propagates `boost` as it is used independent from `boost` in most cases.
>  
> +- `docker-color-output` has been updated from 2.6.1 to 3.0.1. The breaking change is due to the switch to [YAML-based configuration files](https://github.com/devemio/docker-color-output?tab=readme-ov-file#configuration).

```suggestion
- `docker-color-output` has been updated from major version 2 to 3. One breaking change is, that they switched to [YAML-based configuration files](https://github.com/devemio/docker-color-output?tab=readme-ov-file#configuration).
```
