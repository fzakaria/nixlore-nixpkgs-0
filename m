From: "rszyma" <rszyma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: vulkan broken on nvidia
Date: Tue, 25 Nov 2025 22:01:57 +0000
Message-ID: <465070.c3577757567@nixpkgs.nixlore.dev>
In-Reply-To: <465070@nixpkgs.nixlore.dev>
References: <465070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465070#issuecomment-3577757567
X-GitHub-Login: rszyma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, it's an issue with my config. It turns out I had `VK_ICD_FILENAMES = "/run/opengl-driver/share/vulkan/icd.d/nvidia_icd.x86_64.json";` set in my config, which I did set earlier to fix other issue. Unsetting this helps. Sorry for the ping.
