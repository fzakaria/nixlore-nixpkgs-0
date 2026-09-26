From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosvm: enable gfxstream cargo feature
Date: Sat, 26 Sep 2026 09:25:13 +0000
Message-ID: <517528.c5845005422@nixpkgs.nixlore.dev>
In-Reply-To: <517528@nixpkgs.nixlore.dev>
References: <517528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517528#issuecomment-5845005422
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing per review feedback.

@alyssais wrote: "I don't think it's worth adding extra dependencies until we can confirm they can actually be used for something useful."

This thread only ever produced compile + link evidence (`libgfxstream_backend.so.0` in `ldd`); no guest-side proof exists — no `vulkaninfo` / `RUTABAGA_CAPSET_GFXSTREAM_VULKAN` run against a crosvm guest has succeeded, as acknowledged above.

Closing without merging; reopen with a working guest Vulkan demonstration.

Closing comment drafted with AI assistance (OpenCode / MiMo).
