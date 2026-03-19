From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grocy: enforce data directory presence
Date: Thu, 19 Mar 2026 13:33:10 +0000
Message-ID: <500821.c4090169090@nixpkgs.nixlore.dev>
In-Reply-To: <500821@nixpkgs.nixlore.dev>
References: <500821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500821#issuecomment-4090169090
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have the impression that it's not needed because phpfpm-grocy.service always runs after systemd.services.grocy-setup, so the systemd mounts should be present already. Does this also match your understanding?

@nicdumz I also had that impression, and after reading the man page again I think I agree. We can always revisit this in the future if we find it to not be the case.

Thanks for you contribution!
