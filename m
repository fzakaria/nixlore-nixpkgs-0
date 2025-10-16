From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: fix build with Qt 6.10
Date: Thu, 16 Oct 2025 13:39:32 +0000
Message-ID: <452548.c3410943622@nixpkgs.nixlore.dev>
In-Reply-To: <452548@nixpkgs.nixlore.dev>
References: <452548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452548#issuecomment-3410943622
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchpatch` is better in some respects (index-es get removed), `fetchpatch2` in some others (e.g. renames of files, I think).  Some systems don't even provide you an option like `full_index=1`.
