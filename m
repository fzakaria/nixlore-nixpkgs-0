From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Document utility functions used in existing tests
Date: Sun, 14 Dec 2025 13:16:30 +0000
Message-ID: <470481.rc2617084014@nixpkgs.nixlore.dev>
In-Reply-To: <470481.patch.2228e7837e8d@nixpkgs.nixlore.dev>
References: <470481@nixpkgs.nixlore.dev> <470481.patch.2228e7837e8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470481#discussion_r2617084014
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -357,6 +363,9 @@ def check_active(_last_try: bool) -> bool:
>              retry(check_active, timeout)
>  
>      def get_unit_info(self, unit: str, user: str | None = None) -> dict[str, str]:
> +        """
> +        Get a dictionary of systemd unit properties

```suggestion
        Get a dictionary of systemd unit properties as obtained via `systemctl show`
```
