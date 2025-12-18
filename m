From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peerbanhelper: init at 9.2.3, add nixos module
Date: Thu, 18 Dec 2025 16:05:16 +0000
Message-ID: <471934.rc2631677156@nixpkgs.nixlore.dev>
In-Reply-To: <471934.patch.c3315d634fd2@nixpkgs.nixlore.dev>
References: <471934@nixpkgs.nixlore.dev> <471934.patch.c3315d634fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471934#discussion_r2631677156
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peerbanhelper/package.nix b/pkgs/by-name/pe/peerbanhelper/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests.peerbanhelper = nixosTests.peerbanhelper;
> +
> +  meta = {
> +    description = "Automatically block unwanted, leeches and abnormal BT peers";

The description uses "unwanted" as a noun without a proper article. Consider rephrasing to "Automatically block unwanted peers, leeches, and abnormal BT peers" or "Automatically blocks unwanted, leeching, and abnormal BT peers" for better grammar.
```suggestion
    description = "Automatically block unwanted peers, leeches, and abnormal BT peers";
```
