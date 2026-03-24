From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-tlpa: init at 0.2
Date: Tue, 24 Mar 2026 01:45:01 +0000
Message-ID: <501822.rc2978528853@nixpkgs.nixlore.dev>
In-Reply-To: <501822.patch.1d8e3f3d81e2@nixpkgs.nixlore.dev>
References: <501822@nixpkgs.nixlore.dev> <501822.patch.1d8e3f3d81e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501822#discussion_r2978528853
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-tlpa/package.nix b/pkgs/by-name/ri/rime-tlpa/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  meta = {
> +    description = ''
> +      Rime input method schema for Taiwanese Language Phonetic Alphabet (TLPA),
> +      providing support for inputting Taiwanese Hokkien (Bân-lâm-gú / 閩南語)
> +      with Pinyin (拼音) romanization system including 台語拼音 (TLPA), 台語拼音二式 (WSL)
> +      and 閩拼方案 (MP), as well as Zhuyin (注音) and Fanqie (反切) phonetic annotations.
> +    '';

Please don't tick the box if you haven't read pkgs/README.md: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
