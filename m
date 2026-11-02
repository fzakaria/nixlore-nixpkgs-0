From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: matterjs-server: too strict systemd isolation for pings
Date: Mon, 02 Nov 2026 16:00:21 +0000
Message-ID: <582072.c6581759651@nixpkgs.nixlore.dev>
In-Reply-To: <582072@nixpkgs.nixlore.dev>
References: <582072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582072#issuecomment-6581759651
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you like iputils in the service path option, or should I patch that in the package / add that to the wrapper? https://github.com/matter-js/matterjs-server/blob/a7922e85f4b94a5db94a1dbee1a02c685c2ec71d/packages/ws-controller/src/util/network.ts after all just relies on ping being in `PATH`
