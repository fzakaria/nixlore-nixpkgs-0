From: "14NGiestas" <14NGiestas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencode{,-desktop}: 1.3.13 -> 1.4.0
Date: Wed, 08 Apr 2026 02:31:20 +0000
Message-ID: <507779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507779
X-GitHub-Login: 14NGiestas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release v1.4.0 - https://github.com/anomalyco/opencode/releases/tag/v1.4.0

### Breaking Changes
- Diffs in metadata now only contain patch field (removed to/from fields)
- UserMessage.variant moved to userMessage.model.variant

### Highlights
- Alibaba provider rate-limit retry
- OTLP observability export
- Full HTTP proxy support
- TypeScript LSP memory fix

Built on x86_64-linux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/507779
base-commit: 77bbd72922d6b9f52151cea2d0dcbbf9f2581b69
