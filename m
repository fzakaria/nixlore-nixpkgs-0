From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] msbuild-structured-log-viewer: miscellaneous updates
Date: Mon, 16 Mar 2026 16:16:16 +0000
Message-ID: <500060.c4068895060@nixpkgs.nixlore.dev>
In-Reply-To: <500060@nixpkgs.nixlore.dev>
References: <500060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500060#issuecomment-4068895060
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think it would be acceptable to implicitly add autoPatchcilHook to all packages using avalonia?

Couldn't we patch the avalonia packages themselves in overrides.nix?

I'm not sure what's going wrong with the current solution using `dotnetRuntimeDeps`.
