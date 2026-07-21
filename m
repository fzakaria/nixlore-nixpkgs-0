From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi-ffmpeg-codecs: use stdenvNoCC and fix path for aarch64
Date: Tue, 21 Jul 2026 16:07:31 +0000
Message-ID: <544196.c5036288004@nixpkgs.nixlore.dev>
In-Reply-To: <544196@nixpkgs.nixlore.dev>
References: <544196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544196#issuecomment-5036288004
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `stdenvNoCC` change isn't needed, strictly speaking. The C toolchain is only pulled in if it's used (Nix uses lazy evaluation). Using `stdenvNoCC` has become a bit of an urban myth.
