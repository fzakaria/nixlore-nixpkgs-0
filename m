From: "aaronsox" <aaronsox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xai-sdk: init at 1.11.0
Date: Tue, 17 Feb 2026 23:40:04 +0000
Message-ID: <489510.c3917642665@nixpkgs.nixlore.dev>
In-Reply-To: <489510@nixpkgs.nixlore.dev>
References: <489510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489510#issuecomment-3917642665
X-GitHub-Login: aaronsox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Thanks for the review erooke! Addressed in the latest commit:                                                                                                                                                                 
  - Enabled tests (removed doCheck = false)
  - Kept opentelemetry-sdk in pythonRelaxDeps + pythonRelaxDepsHook since it's still needed until #489017 lands
