From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gccNGPackages_16: Init
Date: Sat, 29 Aug 2026 14:24:35 +0000
Message-ID: <557254.c5462946207@nixpkgs.nixlore.dev>
In-Reply-To: <557254@nixpkgs.nixlore.dev>
References: <557254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557254#issuecomment-5462946207
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a quick glance and everything here seems good. Let me know when you're ready for reviews and I'll do a proper look. It does seem to fix the big libstdcxx problem I was having when I was working on gccNGPackages_16 where the std module would refuse to build because a bunch of a trig functions weren't found.
