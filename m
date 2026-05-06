From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: Update to use v1.7.0
Date: Wed, 06 May 2026 04:31:36 +0000
Message-ID: <517090.c4385095674@nixpkgs.nixlore.dev>
In-Reply-To: <517090@nixpkgs.nixlore.dev>
References: <517090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517090#issuecomment-4385095674
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't update the `src` hash, so this is wrong and still builds the old version.  Moreover, we did update libbpf in PR https://github.com/NixOS/nixpkgs/pull/510277
