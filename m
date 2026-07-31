From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: use timedelta for timeouts and durations
Date: Fri, 31 Jul 2026 09:57:48 +0000
Message-ID: <542374.rc3689609070@nixpkgs.nixlore.dev>
In-Reply-To: <542374.patch.d9befc64842c@nixpkgs.nixlore.dev>
References: <542374@nixpkgs.nixlore.dev> <542374.patch.d9befc64842c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542374#discussion_r3689609070
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -512,11 +524,13 @@ def check_failure(_last_try: bool) -> bool:
>              retry(check_failure, timeout)
>              return output
>  
> -    def sleep(self, secs: int) -> None:
> +    def sleep(self, duration: Duration) -> None:

same here re. renamed argument.
