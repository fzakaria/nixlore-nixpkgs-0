From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No driver found for AMD GPU after recent drop of amdvlk
Date: Mon, 09 Mar 2026 09:37:00 +0000
Message-ID: <498169.c4022422906@nixpkgs.nixlore.dev>
In-Reply-To: <498169@nixpkgs.nixlore.dev>
References: <498169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498169#issuecomment-4022422906
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please run `VK_LOADER_DEBUG=driver vulkaninfo --summary` and post the output here in a `` block or a gist?
`hardware.graphics.enable = true;` should install mesa (containing radv) in `/run/opengl-driver/share/vulkan/icd.d`, which should work fine with an RX 9700 XT.
