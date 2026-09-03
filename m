From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpcap: enable RDMA for all supported platforms
Date: Thu, 03 Sep 2026 09:08:39 +0000
Message-ID: <524657.c5523360231@nixpkgs.nixlore.dev>
In-Reply-To: <524657@nixpkgs.nixlore.dev>
References: <524657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524657#issuecomment-5523360231
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes perless NixOS systems very annoying because now perl is in everything that uses iptables. I don't think we should enable this in the normal libpcap. If anything this should've been a separate variant of the library.
