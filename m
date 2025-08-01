From: "ritiek" <ritiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] BK7231GUIFlashTool: init at 50
Date: Fri, 01 Aug 2025 22:11:35 +0000
Message-ID: <430231.rc2248943674@nixpkgs.nixlore.dev>
In-Reply-To: <430231.patch.494e60faa8ff@nixpkgs.nixlore.dev>
References: <430231@nixpkgs.nixlore.dev> <430231.patch.494e60faa8ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430231#discussion_r2248943674
X-GitHub-Login: ritiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bk/BK7231GUIFlashTool/package.nix b/pkgs/by-name/bk/BK7231GUIFlashTool/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    description = "GUI flashing tool for BK7231 chips used in smart home devices";
> +    longDescription = ''
> +      BK7231 GUI Flash Tool a simple Windows application that allows you to flash the
> +      OpenBK firmware to Beken chipset (BK7231T or BK7231N, can also flash BK7231M,
> +      BL2028N and BK7238) based devices without having extensive programming knowledge.
> +    '';
> +    homepage = "https://github.com/openshwprojects/BK7231GUIFlashTool";
> +    license = licenses.mit;

this would have to be changed, upstream doesn't specify a license yet:
https://github.com/openshwprojects/BK7231GUIFlashTool/issues/62
