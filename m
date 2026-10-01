From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] claude-agent-acp: 0.81.2 -> 0.84.0, populate `meta.changelog`
Date: Thu, 01 Oct 2026 01:21:34 +0000
Message-ID: <568364.rc4150902117@nixpkgs.nixlore.dev>
In-Reply-To: <568364.rc4144531536@nixpkgs.nixlore.dev>
References: <568364@nixpkgs.nixlore.dev> <568364.rc4144531536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568364#discussion_r4150902117
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-agent-acp/package.nix b/pkgs/by-name/cl/claude-agent-acp/package.nix
> @@ -29,6 +29,7 @@ buildNpmPackage (finalAttrs: {
>    meta = {
>      description = "ACP-compatible coding agent powered by the Claude Agent SDK";
>      homepage = "https://github.com/agentclientprotocol/claude-agent-acp";
> +    changelog = "https://github.com/agentclientprotocol/claude-agent-acp/releases/tag/${finalAttrs.src.tag}";

Applied in 4d03d90b21d8cf9e8b305cf1da9772db52177bd6.
