From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua51Packages.libluv: fix build
Date: Sat, 18 Apr 2026 07:22:16 +0000
Message-ID: <510964.c4273115211@nixpkgs.nixlore.dev>
In-Reply-To: <510964@nixpkgs.nixlore.dev>
References: <510964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510964#issuecomment-4273115211
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It harversts the names from the commit messages (part before `:`).  But you can add `.passthru.tests` containing anything, so it will be noted by both CI and the updater bot.
