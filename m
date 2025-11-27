From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-cpp-python: disable pythonImportsCheck when cudaSupport is enabled
Date: Thu, 27 Nov 2025 22:39:09 +0000
Message-ID: <465751.c3587438691@nixpkgs.nixlore.dev>
In-Reply-To: <465751@nixpkgs.nixlore.dev>
References: <465751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465751#issuecomment-3587438691
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well... Unfortunately, `pythonImportsCheck` of all packages that depend on and import `llama-cpp-python` will fail too... Not ideal :/
