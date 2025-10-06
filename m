From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.31.6 -> 1.31.7
Date: Mon, 06 Oct 2025 15:35:45 +0000
Message-ID: <449170.c3372344829@nixpkgs.nixlore.dev>
In-Reply-To: <449170@nixpkgs.nixlore.dev>
References: <449170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449170#issuecomment-3372344829
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tools are being backported as kernel upgrades are regularly backported. To prevent breakage from new kernel versions, users should get the updated tools.

@ElvishJerricco let me know if https://github.com/NixOS/nixpkgs/pull/448195 is fine, that PR should make subsequent backports easier.
