From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_latest_libre: mark as broken
Date: Wed, 01 Oct 2025 09:16:43 +0000
Message-ID: <447562.c3355448789@nixpkgs.nixlore.dev>
In-Reply-To: <447562@nixpkgs.nixlore.dev>
References: <447562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447562#issuecomment-3355448789
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no "unfree drivers" in the kernel. Your wifi doesn't work because they removed the firmware loading machinery, because loading non-free firmware is considered worse than the non-free firmware being hardcoded on the hardware, even though only one of those allows for security fixes, or replacing firmware with free one later (which we have precedent for).
