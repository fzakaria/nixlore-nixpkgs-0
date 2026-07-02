From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: pnpm_10_29_2 -> pnpm_10
Date: Thu, 02 Jul 2026 09:25:57 +0000
Message-ID: <537731.c4864215449@nixpkgs.nixlore.dev>
In-Reply-To: <537731@nixpkgs.nixlore.dev>
References: <537731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537731#issuecomment-4864215449
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream main already bumped to electron-builder 26.15.3. current nixpkgs package tracks v2.3.0, which still has 26.8.1. so this PR only removes insecure pnpm pin

next upstream release should bring proper dependency stack
