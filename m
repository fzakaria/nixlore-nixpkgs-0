From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodecode: init at 0.1.22
Date: Sun, 06 Dec 2026 11:41:00 +0000
Message-ID: <594340.rc4816578338@nixpkgs.nixlore.dev>
In-Reply-To: <594340.patch.08c50870fbea@nixpkgs.nixlore.dev>
References: <594340@nixpkgs.nixlore.dev> <594340.patch.08c50870fbea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594340#discussion_r4816578338
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nodecode/package.nix b/pkgs/by-name/no/nodecode/package.nix
> @@ -0,0 +1,191 @@
> [...]
> +
> +    runHook postInstallCheck
> +  '';
> +
> +  meta = {
> +    description = "Self-modifying coding agent organism written in Common Lisp";
> +    homepage = "https://nodecode.ai";
> +    changelog = "https://github.com/nodecode-ai/nodecode/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/nodecode-ai/nodecode/releases/tag/${finalAttrs.src.tag}";
```
