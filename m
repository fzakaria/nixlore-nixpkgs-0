From: "eduardofortesr" <eduardofortesr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] irpf: 2026-1.2 -> 2026-1.3
Date: Sun, 24 May 2026 19:59:56 +0000
Message-ID: <523745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523745
X-GitHub-Login: eduardofortesr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For new packages: please use `nix-shell -p nixpkgs-review --run "nixpkgs-review pr"` (n/a — version bump, but local `nix-build -A irpf` succeeded and the resulting binary launches normally)
- [x] Tested, as applicable:
  - [x] `nix-build -A irpf` from this branch (builds and installs cleanly)
  - [x] Launched the resulting `irpf` binary
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` (n/a — leaf package, no reverse dependencies)
- [x] Determined the impact on package closure size (no meaningful change — same upstream layout, just a newer zip)
- [x] Ensured that relevant documentation is up to date
- [x] Fits CONTRIBUTING.md

## Summary

Atualiza o pacote `irpf` (Imposto de Renda Pessoa Física, da Receita Federal do Brasil) da versão `2026-1.2` para `2026-1.3`, a versão mais recente publicada em https://www.gov.br/receitafederal/pt-br/centrais-de-conteudo/download/pgd/dirpf.

Apenas mudaram `version` e o `hash` do `fetchzip` — nenhuma outra alteração no derivation foi necessária.

cc @rafaelrc (maintainer)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/523745
base-commit: ca0aed114590b1bd8ec2879b02698759ec9e4df4
