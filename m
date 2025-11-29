From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/rl-2511: cleanup
Date: Sat, 29 Nov 2025 20:27:20 +0000
Message-ID: <466359.rc2573175589@nixpkgs.nixlore.dev>
In-Reply-To: <466359.patch.931c0373d0d8@nixpkgs.nixlore.dev>
References: <466359@nixpkgs.nixlore.dev> <466359.patch.931c0373d0d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466359#discussion_r2573175589
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -451,6 +451,8 @@ and [release notes for v18](https://goteleport.com/docs/changelog/#1800-070325).
>  
>  - `services.clamsmtp` is unmaintained and was removed from Nixpkgs.
>  
> +- `services.clickhouse` now has added the `serverConfig` and `userConfig` options. You may also use `extraServerConfig` and `extraUserConfig` to pass plain text XML.

```suggestion
- `services.clickhouse` has added the `serverConfig` and `userConfig` options. You may also use `extraServerConfig` and `extraUserConfig` to pass plain text XML.
```
