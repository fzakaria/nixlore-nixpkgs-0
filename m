From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: use configuration file instead of scattered env vars
Date: Tue, 21 Apr 2026 14:36:15 +0000
Message-ID: <510385.rc3118212774@nixpkgs.nixlore.dev>
In-Reply-To: <510385.rc3113718433@nixpkgs.nixlore.dev>
References: <510385@nixpkgs.nixlore.dev> <510385.rc3113718433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510385#discussion_r3118212774
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
> @@ -309,7 +315,7 @@ def subtest(name: str) -> Iterator[None]:
>  
>          general_symbols = dict(
>              start_all=self.start_all,
> -            test_script=self.test_script,

Fix in #511896
