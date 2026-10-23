From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comfyui: 0.39.2 -> 0.42.4
Date: Fri, 23 Oct 2026 02:33:46 +0000
Message-ID: <577608.c6355999084@nixpkgs.nixlore.dev>
In-Reply-To: <577608@nixpkgs.nixlore.dev>
References: <577608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577608#issuecomment-6355999084
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. Verified the full pin chain:
- ComfyUI v0.42.4 requirements.txt pins frontend 1.55.18, workflow-templates 0.11.94, embedded-docs 0.5.14, comfy-kitchen 0.2.39, comfy-aimdo 0.5.6 — all match.
- comfyui-workflow-templates 0.11.94 requires core 0.3.385, json 0.1.120, media-api 0.3.84, media-video 0.3.101, media-image 0.3.160, media-other 0.3.229, assets-01 0.1.48, assets-02 0.1.21 — all match exactly, no missing/extra subpackage.
- PyPI hashes match the published sdists; nixpkgs-review built 17/17 including comfyui, whose installCheck pip dry-run confirms every requirement is satisfied.
