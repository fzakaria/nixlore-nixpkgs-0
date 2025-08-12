From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installShellFiles: Allow installManPage to take a piped input
Date: Tue, 12 Aug 2025 22:05:02 +0000
Message-ID: <428382.rc2271398193@nixpkgs.nixlore.dev>
In-Reply-To: <428382.patch.49059b8bb818@nixpkgs.nixlore.dev>
References: <428382@nixpkgs.nixlore.dev> <428382.patch.49059b8bb818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428382#discussion_r2271398193
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/installShellFiles.section.md b/doc/hooks/installShellFiles.section.md
> @@ -43,11 +43,28 @@ The manpages must have a section suffix, and may optionally be compressed (with
> [...]
> +```nix
> +{
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    installManPage --name foobar.1 <($out/bin/foobar --manpage)
>    '';
>  }

Should mention `--`
