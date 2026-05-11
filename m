From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: fix voice mode missing library
Date: Mon, 11 May 2026 09:43:57 +0000
Message-ID: <518968.c4419380379@nixpkgs.nixlore.dev>
In-Reply-To: <518968@nixpkgs.nixlore.dev>
References: <518968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518968#issuecomment-4419380379
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For MacOS we already softened the chroot so it should pick up the system's framework and not require patching (I don't have a mac...)
