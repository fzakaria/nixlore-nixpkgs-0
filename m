From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: simplify runCommand, avoid passAsFile, use finalAttrs
Date: Fri, 13 Mar 2026 20:50:15 +0000
Message-ID: <498248.c4057914587@nixpkgs.nixlore.dev>
In-Reply-To: <498248@nixpkgs.nixlore.dev>
References: <498248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498248#issuecomment-4057914587
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, looking at it again to rebase, the `runCommand` bit can be simplified like so, right? That avoids `passAsFile` altogether anyway.
