From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nfs-ganesha: Build with Ceph and DBus support
Date: Mon, 01 Sep 2025 15:36:20 +0000
Message-ID: <432492.rc2314245290@nixpkgs.nixlore.dev>
In-Reply-To: <432492.r3174069291@nixpkgs.nixlore.dev>
References: <432492@nixpkgs.nixlore.dev> <432492.r3174069291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432492#discussion_r2314245290
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nf/nfs-ganesha/0001-Allow-bypassing-dbus-pkg-config-test.patch b/pkgs/by-name/nf/nfs-ganesha/0001-Allow-bypassing-dbus-pkg-config-test.patch
> @@ -0,0 +1,58 @@
> [...]
> +Subject: [PATCH 1/2] Allow bypassing dbus pkg-config test
> +
> +Workaround for broken build, we'll pass in DBUS_INCLUDE_DIRS and
> +DBUS_LIBRARY_PATH manually.
> +---
> + src/CMakeLists.txt | 30 ++++++++++++++++++------------
> + 1 file changed, 18 insertions(+), 12 deletions(-)
> +

```suggestion
```
These headers can be deleted (as well as for the other patch).
