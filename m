From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] installAgentSkills: init hook and convert various
Date: Mon, 31 Aug 2026 03:38:51 +0000
Message-ID: <558216.rc3891542655@nixpkgs.nixlore.dev>
In-Reply-To: <558216.patch.87a4588f09ae@nixpkgs.nixlore.dev>
References: <558216@nixpkgs.nixlore.dev> <558216.patch.87a4588f09ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558216#discussion_r3891542655
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/installAgentSkills.section.md b/doc/hooks/installAgentSkills.section.md
> @@ -0,0 +1,37 @@
> +# `installAgentSkills` {#installAgentSkills}
> +
> +This hook automatically installs LLM agent skills into the proper location in `$out/share/skills/$pname/$skill/`.

This only stages skills under $out/share/skills, clients do not scan package outputs automatically. We should probably document the intended consumer integration.
