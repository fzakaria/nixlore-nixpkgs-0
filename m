From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Wed, 25 Feb 2026 21:25:45 +0000
Message-ID: <463029.rc2855589590@nixpkgs.nixlore.dev>
In-Reply-To: <463029.rc2854893982@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev> <463029.rc2854893982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#discussion_r2855589590
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
> @@ -183,6 +184,7 @@ def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
>          else:
>              return CompletedProcess([], 0)
>  
> +    mock_popen.return_value = Mock()

ah, very nice, done!
