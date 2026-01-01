From: "Red-M" <Red-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glslang: 16.0.0 -> 16.1.0
Date: Thu, 01 Jan 2026 13:52:48 +0000
Message-ID: <469269.c3703717921@nixpkgs.nixlore.dev>
In-Reply-To: <469269@nixpkgs.nixlore.dev>
References: <469269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469269#issuecomment-3703717921
X-GitHub-Login: Red-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This solves the issue that the GCC 15 upgrade has as described in #475479 as 16.1.0 has `#include <cstdint>` for `SPIRV/SpvBuilder.h`.
