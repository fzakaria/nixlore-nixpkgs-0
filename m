From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiosonic: 0.31.1 -> 1.4.1, onecache: 0.8.1 -> 0.10.0
Date: Thu, 29 Oct 2026 01:36:38 +0000
Message-ID: <573620.rc4407852480@nixpkgs.nixlore.dev>
In-Reply-To: <573620.r5691837268@nixpkgs.nixlore.dev>
References: <573620@nixpkgs.nixlore.dev> <573620.r5691837268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573620#discussion_r4407852480
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -90,6 +90,10 @@
>  
>  - `python3Packages.django-health-check` has been updated to major version 4. See its [migration guide](https://codingjoe.dev/django-health-check/migrate-to-v4/) and [changelog](https://github.com/codingjoe/django-health-check/releases/tag/4.0.0) for breaking changes.
>  
> +- `python3Packages.aiosonic` has been updated from 0.31 to 1.3. The deprecated `AioSonicBaseClient` alias was removed, requests are only sent again after a dropped connection when the method is idempotent, and WebSocket frames bigger than 4 MiB now close the connection by default. See the [changelog](https://github.com/sonic182/aiosonic/blob/1.3.2/CHANGELOG.md) for details.
> +
> +- `python3Packages.onecache` has been updated from 0.8 to 0.10. Cache keys are now built from the arguments themselves instead of their `str()`, `LRUCache` evicts the least recently used entry, and several `CacheValue` methods were removed. See the [changelog](https://github.com/sonic182/onecache/blob/0.10.0/CHANGELOG.md) for details.

We do not write notes for libraries
