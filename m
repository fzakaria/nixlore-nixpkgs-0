From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] commet-chat: init at 0.4.2+hotfix.2
Date: Tue, 03 Mar 2026 04:10:45 +0000
Message-ID: <491888.rc2875975636@nixpkgs.nixlore.dev>
In-Reply-To: <491888.patch.697246d75721@nixpkgs.nixlore.dev>
References: <491888@nixpkgs.nixlore.dev> <491888.patch.697246d75721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491888#discussion_r2875975636
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commet-chat/package.nix b/pkgs/by-name/co/commet-chat/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +
> +    wrapProgram $out/bin/commet \
> +      --suffix LD_LIBRARY_PATH : "$out/app/commet-chat/lib"
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://commet.chat";
> +    description = "Your space to connect";

This description is more like a slogan than anything else. 
It would make more sense to copy the first sentence from the README of commet and go with something like "A client for Matrix focused on providing a feature rich experience while maintaining a simple interface"
