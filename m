From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyghidra: init at 12.0
Date: Wed, 14 Jan 2026 13:45:54 +0000
Message-ID: <448010.c3749636289@nixpkgs.nixlore.dev>
In-Reply-To: <448010@nixpkgs.nixlore.dev>
References: <448010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448010#issuecomment-3749636289
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and updated to work with Ghidra 12.0. Jpype1 is slightly newer (1.6.0) than what Pyghidra expects (1.5.2), so needed to add it to `PythonRelaxDeps`
