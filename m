From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: fix GO_LDSO environment variable
Date: Thu, 19 Nov 2026 03:11:36 +0000
Message-ID: <588476.c6998521060@nixpkgs.nixlore.dev>
In-Reply-To: <588476@nixpkgs.nixlore.dev>
References: <588476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588476#issuecomment-6998521060
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I don't know enough about how we deal with ldso to really review this properly. This seems right to me, as I'm not sure why we would grab ldso from the build compiler, but need another set of eyes on it.
