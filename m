From: "Leha44581" <Leha44581@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubyz: init at 0.4.2
Date: Mon, 17 Aug 2026 04:26:41 +0000
Message-ID: <455683.c5311795469@nixpkgs.nixlore.dev>
In-Reply-To: <455683@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683#issuecomment-5311795469
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also get the same vulkan error about device layers as above but that's most likely an upstream issue, it's worth reporting if you can reproduce it.

Can't reproduce, could be a driver issue on your side?
That should be fine, the game only has vulkan for testing purposes at the moment if i remember right, and doesn't actually use it in-game
I previously fixed that with this, which seems to work on my machine
```
wrapProgram $out/bin/Cubyz \
      --prefix VK_LAYER_PATH : "${vulkan-validation-layers}/share/vulkan/explicit_layer.d"
```
