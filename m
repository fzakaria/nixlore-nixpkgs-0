From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: rename services.ollama.models to modelsDir
Date: Wed, 01 Jul 2026 19:41:49 +0000
Message-ID: <537550.r4612378263@nixpkgs.nixlore.dev>
In-Reply-To: <537550@nixpkgs.nixlore.dev>
References: <537550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537550#pullrequestreview-4612378263
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR clarifies the Ollama NixOS module option naming by renaming `services.ollama.models` to `services.ollama.modelsDir`, reducing ambiguity with `services.ollama.loadModels` while preserving backward compatibility via an option rename module.

**Changes:**
- Add `lib.mkRenamedOptionModule` to map `services.ollama.models` → `services.ollama.modelsDir`.
- Rename the option definition to `modelsDir` (including defaults and documentation text).
- Update the systemd service environment and `ReadWritePaths` wiring to use `cfg.modelsDir`.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
