From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/appimage: re-add libgpg-error
Date: Sun, 15 Nov 2026 21:15:01 +0000
Message-ID: <583037.r5912966113@nixpkgs.nixlore.dev>
In-Reply-To: <583037@nixpkgs.nixlore.dev>
References: <583037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583037#pullrequestreview-5912966113
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hey there, thanks for the ping!
Okay so the reason for removing libgpg-error was that the comment in the excludelist hinted that it is only needed via libgcrypt, as libgcrypt has libgpg-error as a dependency:
https://github.com/AppImageCommunity/pkg2appimage/blob/19e30b276ffedf4d3b4b56bc6320f463625a74f8/excludelist#L195

Apparently I missed the libgpg-error mention in line 170 stating that it is needed by other packages.

Reviewed-by: Letgamer <Letgamer@users.noreply.github.com>
