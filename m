From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: fix build with Qt 6.10
Date: Thu, 16 Oct 2025 10:46:53 +0000
Message-ID: <452548.c3410271986@nixpkgs.nixlore.dev>
In-Reply-To: <452548@nixpkgs.nixlore.dev>
References: <452548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452548#issuecomment-3410271986
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've heard that for stability of `fetchpatch2` hashes you need to pass `full_index=1` (in case of GitHub), contrary to `fetchpatch`.
