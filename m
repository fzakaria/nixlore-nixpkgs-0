From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-desktop: init at 1.0.21
Date: Fri, 26 Jun 2026 07:17:40 +0000
Message-ID: <535519.rc3479777469@nixpkgs.nixlore.dev>
In-Reply-To: <535519.patch.4daf8ee6e769@nixpkgs.nixlore.dev>
References: <535519@nixpkgs.nixlore.dev> <535519.patch.4daf8ee6e769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535519#discussion_r3479777469
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-copilot-desktop/package.nix b/pkgs/by-name/gi/github-copilot-desktop/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +  meta = {
> +    description = "GitHub Copilot app is an agent-native desktop experience for agent-driven development";
> +    downloadPage = "https://github.com/github/app/releases";
> +    homepage = "https://github.com/features/ai/github-app";
> +    license = lib.licenses.unfree;
> +    maintainers = [ ];
> +    mainProgram = "github";

This is a prebuilt proprietary binary download; in nixpkgs it’s common to declare `meta.sourceProvenance` (e.g. `binaryNativeCode`) for such packages so tooling can reason about where the code comes from.
