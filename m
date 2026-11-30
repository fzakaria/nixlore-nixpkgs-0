From: "maj7b5" <maj7b5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brscan5: does not provide passthru.saneBackendNames
Date: Mon, 30 Nov 2026 15:34:55 +0000
Message-ID: <595461.c7283230141@nixpkgs.nixlore.dev>
In-Reply-To: <595461@nixpkgs.nixlore.dev>
References: <595461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595461#issuecomment-7283230141
X-GitHub-Login: maj7b5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem. After looking around I found [brscan5: 1.3.1-0 -> 1.8.1-0 - #594251](https://github.com/NixOS/nixpkgs/pull/594251) is already open and contains the necessary change for this fix plus more updates and is currently in the merging process. So as long as this goes through the fix should be in there.
https://github.com/NixOS/nixpkgs/blob/092ff4841025b1821033655d233a3a9a7d12b0ef/pkgs/by-name/br/brscan5/package.nix#L134-L137
