From: "MementoMortes" <MementoMortes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: weston: sddm not starting up with wayland following 15.0.0 update
Date: Tue, 23 Jun 2026 00:03:20 +0000
Message-ID: <496361.c4774255054@nixpkgs.nixlore.dev>
In-Reply-To: <496361@nixpkgs.nixlore.dev>
References: <496361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496361#issuecomment-4774255054
X-GitHub-Login: MementoMortes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was this ever backported to 26.05? I'm now hitting this exact bug on 26.05

Weston moved from 15.0.0 to 15.0.1 last week on nixos-26.05. Weston 15.0.1 includes the patch that fixed this issue, so I would assume this might be related but not exactly the same issue.

Also I'm on `26.11.20260616.567a49d` using `weston-15.0.1` and sddm is behaving fine for me.

What exactly does your system log say? The original error here was `weston: ../libweston/renderer-gl/gl-shaders.c:765: gl_shader_load_config_representation: Assertion `shader->yuv_coefficients_uniform == -1' failed.\n`

I would assume yours will be a different one.
