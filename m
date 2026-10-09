From: "Cleboost" <Cleboost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Fri, 09 Oct 2026 12:02:24 +0000
Message-ID: <571418.c6080481962@nixpkgs.nixlore.dev>
In-Reply-To: <571418@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#issuecomment-6080481962
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `nativeInstallCheckInputs = [ versionCheckHook ];` and `doInstallCheck = true;` (nixpkgs uses `nativeInstallCheckInputs`, not `nativeInstallChecks`). Local install check passes for `photocraft --version`.
