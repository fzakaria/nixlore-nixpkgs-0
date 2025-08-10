From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellcheck: 0.10.0 -> 0.11.0
Date: Sun, 10 Aug 2025 15:59:21 +0000
Message-ID: <430929.c3172733954@nixpkgs.nixlore.dev>
In-Reply-To: <430929@nixpkgs.nixlore.dev>
References: <430929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430929#issuecomment-3172733954
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Encountered it by chance when running `vulnix --system`:
> 
> https://nvd.nist.gov/vuln/detail/CVE-2021-28794

This is a CVE about a vscode-shellcheck extension, not about ShellCheck itself:

> The unofficial ShellCheck extension before 0.13.4 for Visual Studio Code mishandles shellcheck.executablePath.

(Also this is *years* old and has been fixed a long time ago, IIUC)
