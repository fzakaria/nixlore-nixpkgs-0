From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepass: 2.60 -> 2.61.1; remove gtk2
Date: Tue, 28 Jul 2026 13:32:48 +0000
Message-ID: <546595.c5104812364@nixpkgs.nixlore.dev>
In-Reply-To: <546595@nixpkgs.nixlore.dev>
References: <546595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546595#issuecomment-5104812364
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it directly depended on GTK2 in any ways, 'cause direct GTK usage appears being commented.

It probably depended on GTK2 because of Mono's `System.Windows.Forms` support, https://gitlab.winehq.org/mono/mono/-/blob/mono-6.14.1/mcs/class/System.Windows.Forms/System.Windows.Forms/X11DesktopColors.cs#L133-135
