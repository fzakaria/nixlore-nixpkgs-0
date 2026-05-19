From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero: Use release channel
Date: Tue, 19 May 2026 08:10:56 +0000
Message-ID: <519431.c4485717872@nixpkgs.nixlore.dev>
In-Reply-To: <519431@nixpkgs.nixlore.dev>
References: <519431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519431#issuecomment-4485717872
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the failing part in the build.sh script is the unpacking of the macos zotero launcher. I guess without that step, nothing is at $out/Zotero.app/Contents/MacOS/zotero, which would be a breaking change.

I still don't get the cause of this failure, maybe I can debug on a x86_64-darwin machine in some days.
