From: "IdaCryze" <IdaCryze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xemu: Failed to initialize Vulkan renderer: SDL_CreateWindow failed: Failed loading libvulkan.so.1: libvulkan.so.1: cannot open shared object file: No such file or directory
Date: Sun, 11 Jan 2026 14:47:27 +0000
Message-ID: <478908.c3734668205@nixpkgs.nixlore.dev>
In-Reply-To: <478908@nixpkgs.nixlore.dev>
References: <478908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478908#issuecomment-3734668205
X-GitHub-Login: IdaCryze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a side note, regardless of this issue: DO NOT switch the rendering backend while the boot animation is still playing. xemu might end up softlocking or crashing as a result.
