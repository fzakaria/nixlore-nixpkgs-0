From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender: crashes when using GPU rendering with HIP
Date: Tue, 28 Jul 2026 02:59:36 +0000
Message-ID: <530702.c5099419057@nixpkgs.nixlore.dev>
In-Reply-To: <530702@nixpkgs.nixlore.dev>
References: <530702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530702#issuecomment-5099419057
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oy. Not sure if I missed something in my testing or if something changed, but the issue is that OSL pulls in libclang-cpp which pulls in libLLVM still, even though the previous PR removed shared libLLVM from OSL directly.

Anyway, hopefully https://github.com/NixOS/nixpkgs/pull/546530 should fix; testing appreciated.
