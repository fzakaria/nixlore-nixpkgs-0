From: "TRPB" <TRPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kea: Kea services should have RuntimeDirectoryPreserve=False by default
Date: Wed, 01 Apr 2026 19:18:18 +0000
Message-ID: <505771.c4172424672@nixpkgs.nixlore.dev>
In-Reply-To: <505771@nixpkgs.nixlore.dev>
References: <505771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505771#issuecomment-4172424672
X-GitHub-Login: TRPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it happens to me about once every 3-4 weeks. Particularly frustrating when it happens in the middle of the night and I have no network the following morning, all the leases have expired so I can't even ssh into the router to fix it by deleting the lock file

edit: It's only happened since Kea 3.0, before that I was running it for about a year without a single issue, I'm not sure exactly what the cause of the crash is
