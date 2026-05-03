From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-bird-exporter: 1.4.3 -> 1.4.5
Date: Sun, 03 May 2026 13:39:34 +0000
Message-ID: <516082.c4366301633@nixpkgs.nixlore.dev>
In-Reply-To: <516082@nixpkgs.nixlore.dev>
References: <516082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516082#issuecomment-4366301633
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(3 failing due to missing kvm)

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516082 -a nixosTests.prometheus-exporters.bird`
Commit: [`0d02b82ac6c8709d758f1df8ffb84de46b1a029b`](https://github.com/NixOS/nixpkgs/commit/0d02b82ac6c8709d758f1df8ffb84de46b1a029b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d02b82ac6c8709d758f1df8ffb84de46b1a029b..pull/516082/head))
Merge: [`e1f57b2b339cc090c6da62a172ba9be47cdf55fb`](https://github.com/NixOS/nixpkgs/commit/e1f57b2b339cc090c6da62a172ba9be47cdf55fb)

Logs: https://github.com/kybe236/nixpkgs-review-gha/actions/runs/25280548100

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.prometheus-exporters.bird

  :white_check_mark: 1 package built:

- prometheus-bird-exporter

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.prometheus-exporters.bird

  :white_check_mark: 1 package built:

- prometheus-bird-exporter

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nixosTests.prometheus-exporters.bird

  :white_check_mark: 1 package built:

- prometheus-bird-exporter

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nixosTests.prometheus-exporters.bird

  :white_check_mark: 1 package built:

- prometheus-bird-exporter
