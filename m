From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgui-file-dialog: init at 0.6.8
Date: Sun, 05 Oct 2025 06:07:01 +0000
Message-ID: <448722.rc2404302877@nixpkgs.nixlore.dev>
In-Reply-To: <448722.patch.19df1d9e7756@nixpkgs.nixlore.dev>
References: <448722@nixpkgs.nixlore.dev> <448722.patch.19df1d9e7756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448722#discussion_r2404302877
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imgui-file-dialog/package.nix b/pkgs/by-name/im/imgui-file-dialog/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    "dev"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Full featured file dialog for Dear ImGui";
> +    homepage = "https://github.com/aiekick/ImGuiFileDialog";

`meta.changelog` is useful, cuz the update bot includes it in its PR message
```suggestion
    homepage = "https://github.com/aiekick/ImGuiFileDialog";
    changelog = "https://github.com/aiekick/ImGuiFileDialog/releases/tag/v${version}";
```
