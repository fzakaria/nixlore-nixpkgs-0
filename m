From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logind: migrate to settings option
Date: Thu, 21 Aug 2025 22:04:06 +0000
Message-ID: <435407.c3212206896@nixpkgs.nixlore.dev>
In-Reply-To: <435407@nixpkgs.nixlore.dev>
References: <435407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435407#issuecomment-3212206896
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco i adjusted the code. But the type `lib.types.attrsOf utils.systemdUtils.unitOptions.unitOption;` might be off? Appart from that. Is the new version in the way you like?
