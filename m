From: "YongDo-Hyun" <YongDo-Hyun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Wed, 19 Nov 2025 18:25:50 +0000
Message-ID: <463237.rc2543118670@nixpkgs.nixlore.dev>
In-Reply-To: <463237.rc2542990324@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev> <463237.rc2542990324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#discussion_r2543118670
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    '';
> +    homepage = "https://projtlauncher.yongdohyun.org.tr/";
> +    changelog = "https://github.com/Project-Tick/ProjT-Launcher/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [
> +      minion3665
> +      Scrumplex
> +      getchoo

First, I can confirm that I am the maintainer and the one who made the submission for the ProjT-Launcher package. The confusion might have stemmed from my previous attempts to clarify the issue based on external advice.

Second, I apologize if my recent technical explanations sounded overly formal or unnatural. I was using an AI assistant (such as Gemini) to help me draft the most technically precise and accurate explanations regarding the submodule override and the choice between commit hashes vs. tags. My intention was purely to ensure clarity and correctness.

I understand that all communication should come from me personally. I will ensure that all future responses are written and reviewed by me to reflect my own voice and understanding.

Thank you for your patience, and I will now address the remaining technical issues with the package.
