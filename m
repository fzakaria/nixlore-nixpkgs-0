From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gpu-screen-recorder: add overlayUI option with UI package
Date: Sat, 15 Aug 2026 21:40:50 +0000
Message-ID: <519117.rc3790323017@nixpkgs.nixlore.dev>
In-Reply-To: <519117.patch.437771eb5962@nixpkgs.nixlore.dev>
References: <519117@nixpkgs.nixlore.dev> <519117.patch.437771eb5962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519117#discussion_r3790323017
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +
> +  meta = {
> +    description = "Fullscreen overlay UI for GPU Screen Recorder in the style of ShadowPlay";
> +    homepage = "https://git.dec05eba.com/gpu-screen-recorder-ui/about";
> +    license = lib.licenses.gpl3Only;
> +    mainProgram = "gsr-ui";
> +    maintainers = with lib.maintainers; [
> +      AhmedAmr

```suggestion
      AhmedAmr
      keenanweaver
```
