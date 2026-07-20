From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zapzap: 6.5.2.5 -> 7.0
Date: Mon, 20 Jul 2026 10:09:36 +0000
Message-ID: <543474.rc3613485634@nixpkgs.nixlore.dev>
In-Reply-To: <543474.patch.c3b56f4f371c@nixpkgs.nixlore.dev>
References: <543474@nixpkgs.nixlore.dev> <543474.patch.c3b56f4f371c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543474#discussion_r3613485634
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapzap/package.nix b/pkgs/by-name/za/zapzap/package.nix
> @@ -7,14 +7,14 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "rafatosta";
>      repo = "zapzap";
>      tag = finalAttrs.version;
> -    hash = "sha256-VybcZNB0k1DwAmluQpEMuM7cHKI8sGyG284g9E3YcP8=";
> +    hash = "sha256-0LrIx7k9b0+zsmezjF6CmJo4nqU7GPW1HHWAUVVnbzk=";
>    };

```suggestion
  patches = [
    (fetchpatch {
      url = "https://github.com/rafatosta/zapzap/pull/795.patch";
      hash = "sha256-Eqy483+mJHLHsS21B8LnJ9oIqwTRCMVKhHBO8hleBh4=";
    })
  ];
```
