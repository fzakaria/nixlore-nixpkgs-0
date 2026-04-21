From: "smpl" <smpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amnezia-vpn: connect button not displayed
Date: Tue, 21 Apr 2026 08:16:59 +0000
Message-ID: <511827.c4286966661@nixpkgs.nixlore.dev>
In-Reply-To: <511827@nixpkgs.nixlore.dev>
References: <511827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511827#issuecomment-4286966661
X-GitHub-Login: smpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i can reproduce this problem on master

step to reproduce
1. download amnezia-problem-cache.tar.gz
2. stop amnezia-vpn and quit (app)
3. rm -rf .cache/AmneziaVPN.ORG
4. set cache with problem via mv -f  <location of AmneziaVPN.ORG.backup> .cache AmneziaVPN.ORG
5. run app

this problem cache created few months ago, and don't know how reproduce this.
