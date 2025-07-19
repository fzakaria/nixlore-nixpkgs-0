From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-25.05] anubis: 1.19.1 -> 1.21.0
Date: Sat, 19 Jul 2025 13:30:03 +0000
Message-ID: <426666.c3092353312@nixpkgs.nixlore.dev>
In-Reply-To: <426666@nixpkgs.nixlore.dev>
References: <426666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426666#issuecomment-3092353312
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0e63d81965430e57c900c46524d007379c8a7948 is technically a breaking change since the old way of overriding `anubis-xess` won't work anymore. However since the lack of this commit on 25.05 is the main reason why automatic backports are currently broken and most users are probably unaffected by this anyway, I think it's fine.
