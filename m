From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Nixos test driver: Use ty and ruff instead of mypy and pyflakes on test scripts
Date: Fri, 01 May 2026 13:50:07 +0000
Message-ID: <509615.rc3173418788@nixpkgs.nixlore.dev>
In-Reply-To: <509615.patch.3e075f434ab4@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev> <509615.patch.3e075f434ab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615#discussion_r3173418788
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-script-prepend.py b/nixos/lib/test-script-prepend.py
> @@ -92,10 +87,6 @@ def join_all() -> None:
>      return None
>  
>  
> -def log(msg: str):
> -    pass

It's exposed by the test-driver though?
And would thus be a breaking chance for downstream tests, no?
