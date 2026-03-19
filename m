From: "nicdumz" <nicdumz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grocy: enforce data directory presence
Date: Thu, 19 Mar 2026 08:29:42 +0000
Message-ID: <500821.c4088579312@nixpkgs.nixlore.dev>
In-Reply-To: <500821@nixpkgs.nixlore.dev>
References: <500821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500821#issuecomment-4088579312
X-GitHub-Login: nicdumz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need to add this to phpfpm-grocy.service?

I have the impression that it's not needed because phpfpm-grocy.service always runs after systemd.services.grocy-setup, so the systemd mounts should be present already. Does this also match your understanding?

FWIW, I wouldn't mind adding the same dependency to phpfpm-grocy.service, no strong opinion here.
