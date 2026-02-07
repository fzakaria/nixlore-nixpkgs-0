From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SiYuan has Arbitrary File Write via /api/file/copyFile leading to RCE
Date: Sat, 07 Feb 2026 01:15:03 +0000
Message-ID: <487280.c3863256861@nixpkgs.nixlore.dev>
In-Reply-To: <487280@nixpkgs.nixlore.dev>
References: <487280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487280#issuecomment-3863256861
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How is this upstream patch addressing the issue..? It just enumerates a few "sensitive" file path to reject and call it a day, seems easy to exploit especially when NixOS don't have regular file system hierarchy
