From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] music-assistant: 2.9.10 -> 2.9.13
Date: Wed, 12 Aug 2026 08:48:46 +0000
Message-ID: <550156.rc3764914070@nixpkgs.nixlore.dev>
In-Reply-To: <550156.rc3762236923@nixpkgs.nixlore.dev>
References: <550156@nixpkgs.nixlore.dev> <550156.rc3762236923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550156#discussion_r3764914070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
> @@ -278,7 +281,7 @@ async def main():
>  
>  if __name__ == "__main__":
>      run_sync(["pyright", __file__])
> -    run_sync(["ruff", "check", "--ignore=E501", __file__])
> +    run_sync(["ruff", "check", "--ignore=ASYNC210,E501,EXE005", __file__])

https://github.com/astral-sh/ruff/issues/27691
