From: "J0schu" <J0schu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk3: Any gtk3 built program is glitchy
Date: Wed, 07 Jan 2026 20:21:20 +0000
Message-ID: <476995.c3720631626@nixpkgs.nixlore.dev>
In-Reply-To: <476995@nixpkgs.nixlore.dev>
References: <476995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476995#issuecomment-3720631626
X-GitHub-Login: J0schu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are reports that with recent NVIDIA drivers, picom sometimes fails to repaint GTK3 windows properly, leading to flickering or missing redraws. See this thread on the NVIDIA forums: [Picom sometimes doesn’t repaint GTK3 with NVIDIA driver 590.44.01](https://forums.developer.nvidia.com/t/picom-sometimes-doesnt-repaint-gtk-3-with-nvidia-driver-590-44-01/355216)

A temporary workaround for me was to set `use-damage = false` in picom’s config.
