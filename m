From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: reduce keytool noise
Date: Fri, 08 May 2026 16:24:16 +0000
Message-ID: <472580.c4408002675@nixpkgs.nixlore.dev>
In-Reply-To: <472580@nixpkgs.nixlore.dev>
References: <472580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472580#issuecomment-4408002675
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm hesitant however to merge this to master at this stage of zhf, seeing as it causes some pretty expensive rebuilds (libreoffice, the other timers are likely faulty). @NixOS/nixos-release-managers do you prefer this goes to staging? Looking through the history it seems to go to master typically
