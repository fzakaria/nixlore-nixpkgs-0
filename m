From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security/acme: use environmentFile for ACME external account binding (EAB)
Date: Tue, 03 Nov 2026 00:01:27 +0000
Message-ID: <580130.c6591655821@nixpkgs.nixlore.dev>
In-Reply-To: <580130@nixpkgs.nixlore.dev>
References: <580130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580130#issuecomment-6591655821
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello. Fixing the type of the environmentFile option wouldn't be too bad, but I'm trying to understand what your workflow is? Specifically, when you remove the credential from your agenix configuration, what prevents you removing it from `security.acme.defaults.environmentFile` at the same time?
