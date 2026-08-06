From: "whyshouldibother" <whyshouldibother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Speakoflow: init at 1.0.2
Date: Thu, 06 Aug 2026 09:35:46 +0000
Message-ID: <547446.rc3727599857@nixpkgs.nixlore.dev>
In-Reply-To: <547446.rc3726044655@nixpkgs.nixlore.dev>
References: <547446@nixpkgs.nixlore.dev> <547446.rc3726044655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547446#discussion_r3727599857
X-GitHub-Login: whyshouldibother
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

I personally am not the developer. I just have assumed the role to publish the package on linux repos. For getting it out as quickly as possible so that people can test it and give us reviews I have been using the app image and i have no way of testing it on darwin. And i am not sure if the same app image would work on darwin without rebuilding it. 

So for now i am just uploading it for x86_64-linux.  Currently the purpose of uploading it into different repos is automatic updates and desktop integration which the app image is suffering with. 

Later I plan to publish the package by building it from scratch which would support more architecures at ones. For now the build process has some consitency issues so it is on hold. 

Cheers.
