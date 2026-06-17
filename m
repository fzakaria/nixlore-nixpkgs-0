From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kr106: init to 2.5.13
Date: Wed, 17 Jun 2026 12:41:35 +0000
Message-ID: <532108.rc3428166488@nixpkgs.nixlore.dev>
In-Reply-To: <532108.patch.8a8fb0c6e482@nixpkgs.nixlore.dev>
References: <532108@nixpkgs.nixlore.dev> <532108.patch.8a8fb0c6e482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532108#discussion_r3428166488
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kr106/package.nix b/pkgs/by-name/kr/kr106/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Synthesizer plugin emulating the Roland Juno-6, Juno-60 and Juno-106";
> +    homepage = "https://kayrock.org/kr106";

```suggestion
    homepage = "https://kayrock.org/kr106";
    downloadPage = "https://github.com/kayrockscreenprinting/ultramaster_kr106";
    changelog = "https://kayrock.org/kr106/changelog.html";
```
