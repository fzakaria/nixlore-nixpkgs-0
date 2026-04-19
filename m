From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dolibarr: OS Command Injection (RCE) via MAIN_ODT_AS_PDF configuration
Date: Sun, 19 Apr 2026 16:59:42 +0000
Message-ID: <511423.c4276385241@nixpkgs.nixlore.dev>
In-Reply-To: <511423@nixpkgs.nixlore.dev>
References: <511423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511423#issuecomment-4276385241
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@GaetanLepage](https://github.com/GaetanLepage) do you think we can backport 23.0 to 25.11?

In theory, we cannot bump packages to new major versions on the stable releases. I'm not sure if there is an exception for security fixes.

Also, `dolibarr` is already marked as insecure on 25.11: https://github.com/NixOS/nixpkgs/pull/510438.
