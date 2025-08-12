From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installShellFiles: Allow installManPage to take a piped input
Date: Tue, 12 Aug 2025 22:04:44 +0000
Message-ID: <428382.rc2271397821@nixpkgs.nixlore.dev>
In-Reply-To: <428382.patch.49059b8bb818@nixpkgs.nixlore.dev>
References: <428382@nixpkgs.nixlore.dev> <428382.patch.49059b8bb818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428382#discussion_r2271397821
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -16,6 +16,8 @@
>  
>  - The `offrss` package was removed due to lack of upstream maintenance since 2012. It's recommended for users to migrate to another RSS reader
>  
> +- installShellFiles: Allow installManPage to take a piped input, add the `--name` flag for renaming the file when installed.

Should mention `--`
