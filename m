From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uptime-kuma: 1.23.16 -> 2.0.2
Date: Tue, 18 Nov 2025 12:09:54 +0000
Message-ID: <455928.r3477472095@nixpkgs.nixlore.dev>
In-Reply-To: <455928@nixpkgs.nixlore.dev>
References: <455928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455928#pullrequestreview-3477472095
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI seems to be failing because of [Cloudflare's outage](https://www.cloudflarestatus.com/). After that's resolved someone should retry the CI.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455928 --additional-package uptime-kuma_1.tests --additional-package uptime-kuma_2.tests`
Commit: `5d369489c6ac4779138a61e194ae40867c6781c5`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 5 packages built:

- nixpkgs-manual
- uptime-kuma_1
- uptime-kuma_1.tests.uptime-kuma
- uptime-kuma_2
- uptime-kuma_2.tests.uptime-kuma
