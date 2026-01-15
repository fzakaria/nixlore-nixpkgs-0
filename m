From: "dyegoaurelio" <dyegoaurelio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Thu, 15 Jan 2026 18:08:16 +0000
Message-ID: <480395.c3756199675@nixpkgs.nixlore.dev>
In-Reply-To: <480395@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#issuecomment-3756199675
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

edit:
https://github.com/NixOS/nixpkgs/actions/runs/21041282212/job/60503570981?pr=480436

I didn't realize how slow `Check out the PR with full history` step would be 😅

---

@philiptaron I don't expect much performance changes.

The goal of this PR is to simplify ci/pinned.json bumps, such as https://github.com/NixOS/nixpkgs/pull/480141
