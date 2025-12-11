From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nanobind: 2.9.2 -> 2.10.1
Date: Thu, 11 Dec 2025 15:17:45 +0000
Message-ID: <469291.c3642414857@nixpkgs.nixlore.dev>
In-Reply-To: <469291@nixpkgs.nixlore.dev>
References: <469291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469291#issuecomment-3642414857
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nim65s, during during the update to the latest nanobind version, proxsuite failed to build. I needed to make a small adjustment of the python CMakeList file in proxsuite (https://github.com/NixOS/nixpkgs/pull/469291/files#diff-4fa6da5544b511cf26202ef8302e42ebc499fe1a1478517cfcb384f0bebaab72R9). But I have to admit that I do not understand why it is now necessary and why it has not been necessary before. Could you maybe also double check this? Do you have additional insights why proxsuite fails with the latest nanobind version?
