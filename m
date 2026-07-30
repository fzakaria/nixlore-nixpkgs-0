From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccmeter: init at 2.0.0
Date: Thu, 30 Jul 2026 17:29:52 +0000
Message-ID: <507227.c5134156340@nixpkgs.nixlore.dev>
In-Reply-To: <507227@nixpkgs.nixlore.dev>
References: <507227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507227#issuecomment-5134156340
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force-pushed a lint fix: added `__structuredAttrs = true;` for [NPV-166](https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166), which `Lint / nixpkgs-vet` requires on new packages. `nixpkgs-vet` passes now and the build (including the 49 passing tests) is unaffected.

---

disclosure per the [Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): this comment was drafted with Claude Code (claude-opus-5).
