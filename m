From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] photoprism: 261007-65faaae5d -> 261029-963b58c50
Date: Tue, 03 Nov 2026 10:08:09 +0000
Message-ID: <581188.rc4453267076@nixpkgs.nixlore.dev>
In-Reply-To: <581188.patch.4e0531c12dad@nixpkgs.nixlore.dev>
References: <581188@nixpkgs.nixlore.dev> <581188.patch.4e0531c12dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581188#discussion_r4453267076
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photoprism/onnxruntime.nix b/pkgs/by-name/ph/photoprism/onnxruntime.nix
> @@ -0,0 +1,56 @@
> [...]
> +    mv lib/libonnxruntime* $out/lib/
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://photoprism.app";
> +    description = "Photoprism's frontend";

This is not the frontend, right?
