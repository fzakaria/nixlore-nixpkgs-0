From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opentelemetry-util-http: add opentelemetry-semantic-conventions to dependencies
Date: Tue, 27 Oct 2026 07:22:06 +0000
Message-ID: <522313.rc4386048999@nixpkgs.nixlore.dev>
In-Reply-To: <522313@nixpkgs.nixlore.dev>
References: <522313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522313#discussion_r4386048999
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.gitignore b/.gitignore
> @@ -40,3 +40,10 @@ update-git-commits.txt
>  
>  # Usually used for manual backports
>  .worktree/
> +
> +# spec-kit local/generated state (feature.json, extension-local config, integration scratch)

Can you put this in a different PR? It is not related to the fix
