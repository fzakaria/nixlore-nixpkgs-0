From: "Gabgobie" <Gabgobie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.qemuGuest: Service doesn't start on x86-64 Proxmox VM
Date: Sun, 21 Dec 2025 17:49:39 +0000
Message-ID: <457687.c3679173192@nixpkgs.nixlore.dev>
In-Reply-To: <457687@nixpkgs.nixlore.dev>
References: <457687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457687#issuecomment-3679173192
X-GitHub-Login: Gabgobie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. Thanks for sharing your findings. I‘ll have to look into this.

Since you mentioned the dev missing would cause a crash loop, I have to assume that my issue was something else. After manually enabling it, the service didn‘t crash and the Proxmox UI started showing the additional information.
