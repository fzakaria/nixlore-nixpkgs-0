From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: deprecate shell_interact()
Date: Thu, 25 Jun 2026 09:40:48 +0000
Message-ID: <535097.c4797861940@nixpkgs.nixlore.dev>
In-Reply-To: <535097@nixpkgs.nixlore.dev>
References: <535097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535097#issuecomment-4797861940
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the thing is, the shell_interact for QEMU VMs has really bad UX and was the reason my former boss asked me to build this whole SSH backdoor thing in the first place.

thanks, that makes sense. in my experience it'd been buggy as well.

for what it's worth, i think my nspawn version seemed to fare a bit better in that regard (no longer would prevent you from re-entering such a session - i think we had an open ticket on that for QEMU here somewhere).

in that sense, the UX might be salvageable for QEMU as well, given a fix for such an issue.
