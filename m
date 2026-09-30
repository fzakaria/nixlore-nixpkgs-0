From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] claude-agent-acp: 0.81.2 -> 0.84.0, populate `meta.changelog`
Date: Wed, 30 Sep 2026 12:26:18 +0000
Message-ID: <568364.rc4144531536@nixpkgs.nixlore.dev>
In-Reply-To: <568364.patch.4d03d90b21d8@nixpkgs.nixlore.dev>
References: <568364@nixpkgs.nixlore.dev> <568364.patch.4d03d90b21d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568364#discussion_r4144531536
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-agent-acp/package.nix b/pkgs/by-name/cl/claude-agent-acp/package.nix
> @@ -29,6 +29,7 @@ buildNpmPackage (finalAttrs: {
>    meta = {
>      description = "ACP-compatible coding agent powered by the Claude Agent SDK";
>      homepage = "https://github.com/agentclientprotocol/claude-agent-acp";
> +    changelog = "https://github.com/agentclientprotocol/claude-agent-acp/releases/tag/${finalAttrs.src.tag}";

```suggestion
    changelog = "https://github.com/agentclientprotocol/claude-agent-acp/releases/tag/v${finalAttrs.version}";
```
