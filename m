From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nrc-wrapper-go: init at v1.3.8-2
Date: Tue, 16 Sep 2025 18:15:32 +0000
Message-ID: <443525.rc2353291205@nixpkgs.nixlore.dev>
In-Reply-To: <443525.patch.7840794c5e0d@nixpkgs.nixlore.dev>
References: <443525@nixpkgs.nixlore.dev> <443525.patch.7840794c5e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443525#discussion_r2353291205
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nr/nrc-wrapper-go/package.nix b/pkgs/by-name/nr/nrc-wrapper-go/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  postInstall = ''
> +    mv $out/bin/main $out/bin/nrc-wrapper
> +  '';
> +
> +  meta = with lib; {
> +    description = "NoRisk-Client wrapper for 3rd-Party Minecraft launchers written in go";
> +    homepage = "https://github.com/technicfan/nrc-wrapper-go/tree/main";
> +    license = licenses.gpl3Only;

https://github.com/technicfan/nrc-wrapper-go/blob/920e8b9c73aec8a2621ac9f04778cb5ba80f257a/LICENSE#L639-L640
```suggestion
    license = licenses.gpl3Plus;
```
