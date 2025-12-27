From: "awa2333" <awa2333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] rime-flypy: init at 20240827
Date: Sat, 27 Dec 2025 13:32:15 +0000
Message-ID: <474482.rc2649140188@nixpkgs.nixlore.dev>
In-Reply-To: <474482.rc2649122629@nixpkgs.nixlore.dev>
References: <474482@nixpkgs.nixlore.dev> <474482.rc2649122629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474482#discussion_r2649140188
X-GitHub-Login: awa2333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-flypy/package.nix b/pkgs/by-name/ri/rime-flypy/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    "PREFIX=$(out)"
> +  ];
> +  nativeBuildInputs = [
> +    librime
> +  ];
> +  meta = {
> +    description = "flypy schema for rime";
> +    longDescription = "小鹤音形 rime 挂接文件";

I am sorry about using short words as longDescription, but I saw some Chinese typing schema both using English as meta.description. I mean without "小鹤音形" in Chinese, It may make some Chinese hard to find this schema. Should I still remove the longDescription or just use Chinese in description?
