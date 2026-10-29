From: "dtvillafana" <dtvillafana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hokum: init at 0.1.3
Date: Thu, 29 Oct 2026 19:32:15 +0000
Message-ID: <580575.rc4416994018@nixpkgs.nixlore.dev>
In-Reply-To: <580575.rc4416429524@nixpkgs.nixlore.dev>
References: <580575@nixpkgs.nixlore.dev> <580575.rc4416429524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580575#discussion_r4416994018
X-GitHub-Login: dtvillafana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hokum/package.nix b/pkgs/by-name/ho/hokum/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +      "v([0-9]+[.][0-9]+[.][0-9]+)"
> +    ];
> +  };
> +
> +  meta = {
> +    description = "Freedesktop notification daemon for Wayland, drawn with Rune";
> +    homepage = "https://hokum.app";
> +    changelog = "https://github.com/anomalyco/hokum/releases/tag/v${finalAttrs.version}";

Agreed—applied in d8892a44494f8ca6eb99835816ce7cace40ea002; the changelog now uses `${finalAttrs.src.tag}` rather than duplicating the tag format.

Validation of this follow-up on x86_64-linux: sandboxed build passed, all 37 upstream tests passed (none skipped), version/help checks passed, installed service paths were inspected, and formatting, metadata/update-script evaluation, and `git diff --check` passed. Live/headless graphical integration tests were not rerun for this follow-up.

Automation disclosure: these fixes and replies were prepared using OpenCode with OpenAI GPT-6.1 Sol; the commit retains an `Assisted-by` trailer.
