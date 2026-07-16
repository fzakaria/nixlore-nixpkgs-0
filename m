From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation/Feature: Preferred install option for packages
Date: Thu, 16 Jul 2026 09:46:53 +0000
Message-ID: <540501.c4990443401@nixpkgs.nixlore.dev>
In-Reply-To: <540501@nixpkgs.nixlore.dev>
References: <540501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540501#issuecomment-4990443401
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Indeed nixos-search should say "how to use" instead of "how to install" ; a better attribute name would be `preferred` (**optionally** if we keep the "preferred" and not hard checked usage way, but since packages/programs don't have a `.description` / `.meta.description` attribute, I don't think it would be acceptable) + `Usage` (or "Use" / "Consume", not "Install") + `Options` (if `"run"` / `"shell"` should not be supported). it being NixOS specific (while Home Manger is soon going to be official too) seems weird to me
2. 
3. If it is an arbitrary string, a per package/program `description` / `meta.description` feels like a natural precedence. if we want a structured doc, I don't know if we should instead go with a listOf str / str enum if that was to be accepted
