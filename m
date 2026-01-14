From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pandoralauncher: init at 2.7.3
Date: Wed, 14 Jan 2026 15:21:53 +0000
Message-ID: <479811.c3750069408@nixpkgs.nixlore.dev>
In-Reply-To: <479811@nixpkgs.nixlore.dev>
References: <479811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479811#issuecomment-3750069408
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix can't run dynamically linked executables (this is intentional by design) which includes the java installation downloaded by the launcher. This means you have to  wrap the program with java, a common practice in Nix when dealing with Minecraft launchers. For this to work the launcher should have a setting for a custom java path.
