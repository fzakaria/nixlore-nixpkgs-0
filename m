From: "rschaffar" <rschaffar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gogcli: 0.29.0 -> 0.36.0
Date: Sat, 22 Aug 2026 11:35:38 +0000
Message-ID: <552706.c5379998830@nixpkgs.nixlore.dev>
In-Reply-To: <552706@nixpkgs.nixlore.dev>
References: <552706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552706#issuecomment-5379998830
X-GitHub-Login: rschaffar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just FYI why 0.37.0 will take a bit longer. It requires go >= 1.26.6 which is in staging-next but not on master yet. iiuc this means the best way forward is to wait until this is merged? Temporarily patching the required dependencies feels off.

I have everything ready for when this happens and would open a, or review an existing PR then.
