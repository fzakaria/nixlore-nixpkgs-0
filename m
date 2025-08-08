From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seiri: init at 0.4.3
Date: Fri, 08 Aug 2025 04:09:59 +0000
Message-ID: <431095.rc2261889593@nixpkgs.nixlore.dev>
In-Reply-To: <431095.rc2255719056@nixpkgs.nixlore.dev>
References: <431095@nixpkgs.nixlore.dev> <431095.rc2255719056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431095#discussion_r2261889593
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seiri/package.nix b/pkgs/by-name/se/seiri/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  cargoHash = "sha256-qsyrYxdGtjiJmV1KuCLq8MpdZ+KxMIzLe4HKxNxcXK8=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Language-agnostic project visualization tool";
> +    homepage = "https://github.com/tarolling/seiri";
> +    changelog = "https://github.com/tarolling/seiri/releases/tag/${finalAttrs.src.tag}";

Is this required style by Nixpkgs right now?  I understand the override issue, but I much prefer `src.tag` over `version` to be honest.
