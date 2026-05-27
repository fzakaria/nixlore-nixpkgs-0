From: "wduo87391" <wduo87391@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] project-graph: init at 3.0.7
Date: Wed, 27 May 2026 12:13:21 +0000
Message-ID: <524799.rc3310683836@nixpkgs.nixlore.dev>
In-Reply-To: <524799.rc3310491303@nixpkgs.nixlore.dev>
References: <524799@nixpkgs.nixlore.dev> <524799.rc3310491303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524799#discussion_r3310683836
X-GitHub-Login: wduo87391
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/project-graph/package.nix b/pkgs/by-name/pr/project-graph/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  meta = {
> +    description = "Node-based visual tool for organizing thoughts and notes"; # 确保首字母大写且无句号
> +    homepage = "https://graphif.dev/";
> +    license = with lib.licenses; [
> +      mit
> +      gpl3Plus
> +    ];
> +    mainProgram = "project-graph";

Yes, I used AI to assist in resolving the offline sandbox bundling issues for Tauri v2 and formatting the expressions, but all code has been manually verified and tested locally on my machine. 

Thank you for reminding me about the policy! I will update the commit message to include the `Assisted-by` tag along with the other fixes shortly.
