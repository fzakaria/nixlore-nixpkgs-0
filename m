From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgui-file-dialog: init at 0.6.8
Date: Sun, 05 Oct 2025 06:02:13 +0000
Message-ID: <448722.rc2404301890@nixpkgs.nixlore.dev>
In-Reply-To: <448722.patch.19df1d9e7756@nixpkgs.nixlore.dev>
References: <448722@nixpkgs.nixlore.dev> <448722.patch.19df1d9e7756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448722#discussion_r2404301890
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imgui-file-dialog/package.nix b/pkgs/by-name/im/imgui-file-dialog/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  meta = {
> +    description = "Full featured file dialog for Dear ImGui";
> +    homepage = "https://github.com/aiekick/ImGuiFileDialog";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ZZBaron ];
> +    platforms = lib.platforms.all;
> +  };
> +}

needs a Nixfmt v1 run
