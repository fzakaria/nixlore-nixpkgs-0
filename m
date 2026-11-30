From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatpak: 1.18.4 -> 1.18.6, adopt
Date: Mon, 30 Nov 2026 18:31:49 +0000
Message-ID: <595692.r6118094063@nixpkgs.nixlore.dev>
In-Reply-To: <595692@nixpkgs.nixlore.dev>
References: <595692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595692#pullrequestreview-6118094063
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

read through the upstream diff, seems fine and solid. has been in other distros for a week or so now, so we don't expect issues.

note that before CVSS score changed it, the first vulnerability was assessed "critical" by upstream and the second was "high".

built on {x86_64,aarch64}-linux and tested on my x86_64-linux machine, seems fine overall. we don't use flatpak normally, but we were able to run some flatpak programs just fine, including seeing functionality change as we restricted things with flatseal.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
