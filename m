From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginx-config-formatter: enable and fix strictDeps
Date: Sat, 30 May 2026 09:46:53 +0000
Message-ID: <525888.c4582456374@nixpkgs.nixlore.dev>
In-Reply-To: <525888@nixpkgs.nixlore.dev>
References: <525888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525888#issuecomment-4582456374
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, we only need native `python3` for the custom `checkPhase`, so it's now in `nativeCheckInputs` instead.
