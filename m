From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.planta: init at 1.3.1
Date: Thu, 03 Sep 2026 15:42:17 +0000
Message-ID: <559409.c5528216330@nixpkgs.nixlore.dev>
In-Reply-To: <559409@nixpkgs.nixlore.dev>
References: <559409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559409#issuecomment-5528216330
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done. The package now replaces the manifest's `0.0.0` placeholder with `${finalAttrs.version}` in `postPatch`, matching upstream's release workflow. I verified the package builds, the manifest check passes, and the installed manifest reports `1.3.1`.
