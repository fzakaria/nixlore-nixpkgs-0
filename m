From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koboldcpp: 1.105.4 -> 1.110
Date: Wed, 11 Mar 2026 14:49:17 +0000
Message-ID: <498881.c4039762291@nixpkgs.nixlore.dev>
In-Reply-To: <498881@nixpkgs.nixlore.dev>
References: <498881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498881#issuecomment-4039762291
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think https://github.com/NixOS/nixpkgs/pull/498881#issuecomment-4039634943 fails because https://github.com/LostRuins/koboldcpp/blob/389773070f45c1bc146b7c80a09409d7bca9dd36/ggml/src/ggml-vulkan/vulkan-shaders/vulkan-shaders-gen.cpp spawns too many parallel `glslc` processes and hits the process fork limit on GHA?

https://github.com/LostRuins/koboldcpp/blob/389773070f45c1bc146b7c80a09409d7bca9dd36/ggml/src/ggml-vulkan/vulkan-shaders/vulkan-shaders-gen.cpp#L330-L331
