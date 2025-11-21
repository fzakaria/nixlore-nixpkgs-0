From: "cboecking" <cboecking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] http-nu: init at 0.5.0
Date: Fri, 21 Nov 2025 02:04:06 +0000
Message-ID: <458947.c3560995927@nixpkgs.nixlore.dev>
In-Reply-To: <458947@nixpkgs.nixlore.dev>
References: <458947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458947#issuecomment-3560995927
X-GitHub-Login: cboecking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! I've applied the requested changes:

- Added `versionCheckHook` and `nix-update-script` to function parameters
- Added install check configuration with `doInstallCheck`, `nativeInstallCheckInputs`, and `versionCheckProgramArg`
- Added `passthru.updateScript`

Build verified successfully with version checking working as expected.
