From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: add libraries needed for Remote Play Together to Steam environment
Date: Tue, 03 Nov 2026 19:44:55 +0000
Message-ID: <582780.c6613790360@nixpkgs.nixlore.dev>
In-Reply-To: <582780@nixpkgs.nixlore.dev>
References: <582780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582780#issuecomment-6613790360
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I'm fairly sure this is wrong. XTest should at least be coming from the runtime already, given Steam Input uses it extensively and it works with no issues there. libvdpau might be used for hardware video encode on Nvidia but I don't have Nvidia hardware to test.
