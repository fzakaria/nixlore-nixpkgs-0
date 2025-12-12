From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpaca: 8.5.0 -> 8.5.1
Date: Fri, 12 Dec 2025 04:50:25 +0000
Message-ID: <470039.c3644896569@nixpkgs.nixlore.dev>
In-Reply-To: <470039@nixpkgs.nixlore.dev>
References: <470039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470039#issuecomment-3644896569
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How so? This could simply be set to `1` again in the instance's settings. Though this should only apply to added instances.

Since we vendor the default instance (built with `pkgs.ollama`), vulkan support should need `alpaca` to be overridden: `(pkgs.alpaca.override { ollama = pkgs.ollama-vulkan; })`.
