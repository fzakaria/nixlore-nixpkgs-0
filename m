From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Speakoflow: init at 1.0.2
Date: Thu, 06 Aug 2026 05:08:52 +0000
Message-ID: <547446.rc3726044655@nixpkgs.nixlore.dev>
In-Reply-To: <547446.patch.346010ecd928@nixpkgs.nixlore.dev>
References: <547446@nixpkgs.nixlore.dev> <547446.patch.346010ecd928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547446#discussion_r3726044655
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speakoflow/package.nix b/pkgs/by-name/sp/speakoflow/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      --dir=$out/share/applications \
> +      ${appimageContents}/usr/share/applications/SpeakoFlow.desktop
> +  '';
> +  meta = with lib; {
> +    description = "A free, open-source, local-first voice-to-text desktop application with offline speech recognition, AI-assisted writing, speech cleanup, translation, and a system-wide voice assistant.";
> +    homepage = "https://speakoflow.com";
> +    license = licenses.mit;
> +    platforms = [ "x86_64-linux" ];

this program appears to support Darwin as well. any reason for only supporting x64 linux?
