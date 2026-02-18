From: "aaronsox" <aaronsox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xai-sdk: init at 1.11.0
Date: Wed, 18 Feb 2026 00:40:33 +0000
Message-ID: <489510.c3917830339@nixpkgs.nixlore.dev>
In-Reply-To: <489510@nixpkgs.nixlore.dev>
References: <489510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489510#issuecomment-3917830339
X-GitHub-Login: aaronsox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erooke Thanks for the feedback—I've addressed all points: simplified build-system (dropped hatchling/hatch-fancy-pypi-readme), trimmed pythonRelaxDeps to just grpcio and opentelemetry-sdk (pending #489017), enabled tests (they pass in sandbox), added pythonImportsCheck and platforms meta. nixpkgs-review confirms clean builds. Ready for re-review/merge!
