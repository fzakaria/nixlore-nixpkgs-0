From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cm-unicode: fix install phase
Date: Thu, 05 Mar 2026 13:35:19 +0000
Message-ID: <496829.c4005102508@nixpkgs.nixlore.dev>
In-Reply-To: <496829@nixpkgs.nixlore.dev>
References: <496829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496829#issuecomment-4005102508
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`InstallPhase` got flagged as a potential environment variable that was not in `env`, lucky find :)
