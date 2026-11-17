From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean2: drop
Date: Tue, 17 Nov 2026 13:01:51 +0000
Message-ID: <589501.rc4599906458@nixpkgs.nixlore.dev>
In-Reply-To: <589501.patch.3c32c3a3c3f9@nixpkgs.nixlore.dev>
References: <589501@nixpkgs.nixlore.dev> <589501.patch.3c32c3a3c3f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589501#discussion_r4599906458
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1432,6 +1432,7 @@ mapAliases {
>    ldash = throw "'ldash' has been removed due to lack of maintenance"; # Add 2026-10-26
>    leaf = throw "'leaf' has been removed as it is unmaintained. Consider using 'fastfetch' instead"; # Added 2026-04-24
>    leafnode = throw "'leafnode' has been removed as it is unmaintained and depends on EOL library PCRE. Consider using leafnode1 instead"; # Added 2026-07-30
> +  lean2 = throw "'lean2' has been removed, as it has been unmaintained upstream since October 2018 and archived upstream sinc June 2026. Consider using 'lean4' instead."; # Added 2026-11-17

```suggestion
  lean2 = throw "'lean2' has been removed, as it has been unmaintained upstream since October 2018 and archived upstream since June 2026. Consider using 'lean4' instead."; # Added 2026-11-17
```
