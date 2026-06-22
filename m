From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] home-assistant: 2026.6.2 -> 2026.6.3
Date: Mon, 22 Jun 2026 00:14:24 +0000
Message-ID: <531142.c4763750329@nixpkgs.nixlore.dev>
In-Reply-To: <531142@nixpkgs.nixlore.dev>
References: <531142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531142#issuecomment-4763750329
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

havent had time to debug yet, this version seems to have introduced a regression with matter/thread devices - total connection loss. reverting to before this change works fine. All the services individually (ha/matter-server/otbr) look fine, but ha says all of them (matter/thread devices) are unreachable. Will try to replicate on 2026.6.4 when it hits unstable
