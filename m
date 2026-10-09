From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdiff-backup: add optional dependencies
Date: Fri, 09 Oct 2026 19:51:34 +0000
Message-ID: <568714.c6088159449@nixpkgs.nixlore.dev>
In-Reply-To: <568714@nixpkgs.nixlore.dev>
References: <568714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568714#issuecomment-6088159449
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like pylibacl pulls in acl which is linux only and breaks the build on darwin systems. I guess this should be added conditionally for linux builds
