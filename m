From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purefetch: init at 0.2.7
Date: Fri, 24 Jul 2026 12:38:48 +0000
Message-ID: <545037.c5069929123@nixpkgs.nixlore.dev>
In-Reply-To: <545037@nixpkgs.nixlore.dev>
References: <545037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545037#issuecomment-5069929123
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coolcuber Applied both remaining suggestions (compound `OR` license, dropped the redundant `versionCheckProgramArg`) and force-pushed. `platforms` stays `linux ++ darwin` — rationale in the thread above. Build + versionCheckPhase re-verified locally on x86_64-linux.
