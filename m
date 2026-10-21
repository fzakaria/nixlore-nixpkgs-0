From: "MaxWipfli" <MaxWipfli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: insync
Date: Wed, 21 Oct 2026 12:11:28 +0000
Message-ID: <576779.c6315584659@nixpkgs.nixlore.dev>
In-Reply-To: <576779@nixpkgs.nixlore.dev>
References: <576779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576779#issuecomment-6315584659
X-GitHub-Login: MaxWipfli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed that using a `patchelf` which includes https://github.com/NixOS/patchelf/pull/672 (the fix for https://github.com/NixOS/patchelf/issues/674) fixes the second issue, and the combined fix makes `insync` build and run properly again.

You can find my working code here: https://github.com/MaxWipfli/nixpkgs/tree/insync_rm_debug_elf. I did not open a PR since I don't think the `patchelf` override is Nixpkgs-quality.

(I used Codex with GPT-6.1-Sol for debugging these issues.)
