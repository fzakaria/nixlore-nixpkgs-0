From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.oracle.oracle-java: init at 24.1.2
Date: Tue, 14 Oct 2025 21:14:50 +0000
Message-ID: <452061.rc2430484205@nixpkgs.nixlore.dev>
In-Reply-To: <452061.patch.9d2ea77076be@nixpkgs.nixlore.dev>
References: <452061@nixpkgs.nixlore.dev> <452061.patch.9d2ea77076be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452061#discussion_r2430484205
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -6,6 +6,7 @@
>    config,
>    fetchurl,
>    jdk,
> +  jdk24,

This sounds odd and should not be added here.
