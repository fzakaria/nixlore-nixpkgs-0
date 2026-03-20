From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/anubis: TCP BINDs broken
Date: Fri, 20 Mar 2026 08:24:59 +0000
Message-ID: <482485.c4096532170@nixpkgs.nixlore.dev>
In-Reply-To: <482485@nixpkgs.nixlore.dev>
References: <482485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482485#issuecomment-4096532170
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry, have been busy, @corps-fini, you implemented the assert/checks, can we just remove the assert and have it be a warning instead for future edge cases? ~~And also fix this one?~~ I can probably sort out a PR for the warning if you don't.

edit: wait, @Labdabeta, if you define METRICS_BIND, is this issue still present? I think that might be your issue, as the module is implemented currently it requires both BIND and METRICS_BIND to be explicitly defined.
