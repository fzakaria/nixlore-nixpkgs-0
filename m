From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlink-cli: init at 0.1.18
Date: Fri, 09 Oct 2026 23:11:16 +0000
Message-ID: <563077.rc4235300555@nixpkgs.nixlore.dev>
In-Reply-To: <563077.patch.c4b050da85c3@nixpkgs.nixlore.dev>
References: <563077@nixpkgs.nixlore.dev> <563077.patch.c4b050da85c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563077#discussion_r4235300555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlink-cli/package.nix b/pkgs/by-name/gi/gitlink-cli/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    description = "Command-line tool for the GitLink (确实开源) code hosting platform";
> +    longDescription = ''
> +      The official GitLink CLI tool — built for humans and AI Agents. Covers
> +      repository management, issue tracking, pull requests, CI/CD, and
> +      AI-powered workflows.
> +    '';
> +    homepage = "https://github.com/ccfos/gitlink-cli";
> +    changelog = "https://github.com/ccfos/gitlink-cli/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/ccfos/gitlink-cli/releases/tag/${finalAttrs.src.tag}";
```
