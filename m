From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uptime-kuma: 1.23.16 -> 2.0.2
Date: Mon, 17 Nov 2025 18:44:37 +0000
Message-ID: <455928.rc2535160981@nixpkgs.nixlore.dev>
In-Reply-To: <455928@nixpkgs.nixlore.dev>
References: <455928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455928#discussion_r2535160981
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -439,6 +439,14 @@ and [release notes for v18](https://goteleport.com/docs/changelog/#1800-070325).
>  
>  - The third-party `ant-contrib` is no longer included in the `ant` package.
>  
> +- The `pkgs.uptime-kuma` package now throws a warning regarding migration to the v2.x.x series. Migration can be completed by setting `services.uptime-kuma.package` to `pkgs.uptime-kuma_2`.

```suggestion
- The `pkgs.uptime-kuma` package now shows a warning regarding migration to v2.x.x series. Migration can be completed by setting `services.uptime-kuma.package` to `pkgs.uptime-kuma_2`.
```
