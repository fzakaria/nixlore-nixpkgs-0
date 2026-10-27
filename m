From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapfast: 0.19.0 -> 0.21.1
Date: Tue, 27 Oct 2026 19:44:08 +0000
Message-ID: <579595.rc4393337302@nixpkgs.nixlore.dev>
In-Reply-To: <579595.patch.30fc4472ba17@nixpkgs.nixlore.dev>
References: <579595@nixpkgs.nixlore.dev> <579595.patch.30fc4472ba17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579595#discussion_r4393337302
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapfast/package.nix b/pkgs/by-name/za/zapfast/package.nix
> @@ -24,6 +26,9 @@
>  
>  let
>    runtimeLibraries = [
> +    alsa-lib
> +    pipewire
> +    libpulseaudio

```suggestion

```
