From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openclaw: init at 2026.2.26
Date: Sat, 31 Jan 2026 22:48:03 +0000
Message-ID: <485407.rc2750138483@nixpkgs.nixlore.dev>
In-Reply-To: <485407.rc2749982206@nixpkgs.nixlore.dev>
References: <485407@nixpkgs.nixlore.dev> <485407.rc2749982206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485407#discussion_r2750138483
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    homepage = "https://openclaw.ai";
> +    changelog = "https://github.com/openclaw/openclaw/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.mit;
> +    mainProgram = "openclaw";
> +    maintainers = with lib.maintainers; [ chrisportela ];
> +    platforms = with lib.platforms; linux ++ darwin;
> +    knownVulnerabilities = [
> +      "Project is in early development and uses LLMs to parse untrusted content while having full access to system by default."

Agreed. It wasn't clear enough at first. I think it's better now.
