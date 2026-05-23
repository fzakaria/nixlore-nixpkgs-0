From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfs3g: modernize, adopt, stop using fuse2
Date: Sat, 23 May 2026 12:45:04 +0000
Message-ID: <523159.c4525390139@nixpkgs.nixlore.dev>
In-Reply-To: <523159@nixpkgs.nixlore.dev>
References: <523159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523159#issuecomment-4525390139
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a clear upstream to fix compilation if it breaks, and there are no setuid binaries. This is better than fuse2 on both counts, and equating maintenance with pointless busywork is only creating problems. The fact that people wanting to drop fuse2 do not mention fusermount as a cause to have any urgency at all just tells us that they are somewhat careless about writing PR descriptions.
