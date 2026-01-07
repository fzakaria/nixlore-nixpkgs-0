From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add rule for `pam_umask`
Date: Wed, 07 Jan 2026 20:26:32 +0000
Message-ID: <464322.c3720647384@nixpkgs.nixlore.dev>
In-Reply-To: <464322@nixpkgs.nixlore.dev>
References: <464322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464322#issuecomment-3720647384
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LordGrimmauld See https://github.com/NixOS/nixpkgs/issues/346922#issuecomment-3707761083 for the whole plan and reasoning behind it. The short version is that this PR adds pam_umask support in a backward compatible fashion, and a follow-up PR makes a mostly-fine-but-technically-breaking change that enables the rule as a default. (And not just for `login`, apparently - the exact set of services is TBD.)
