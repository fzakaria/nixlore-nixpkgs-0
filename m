From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Tue, 16 Jun 2026 19:29:05 +0000
Message-ID: <530138.rc3423469758@nixpkgs.nixlore.dev>
In-Reply-To: <530138.rc3423083652@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev> <530138.rc3423083652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#discussion_r3423469758
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +  meta = {
> +    description = "Command-line interface for Proton Drive";
> +    homepage = "https://github.com/ProtonDriveApps/sdk/tree/${finalAttrs.src.rev}/js/cli";
> +    changelog = "https://github.com/ProtonDriveApps/sdk/blob/${finalAttrs.src.rev}/js/cli/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ cameroncandau ];
> +    mainProgram = "proton-drive";
> +    platforms = [ "x86_64-linux" ];

Ah sorry I missed your comment about this in the PR body. I think it would be nice to at least extend this to `lib.platforms.linux`. I can later try to verify that it at least builds on aarch64.
