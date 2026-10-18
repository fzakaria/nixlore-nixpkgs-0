From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-26.05 iteration 9 - 2026-10-16
Date: Sun, 18 Oct 2026 15:02:17 +0000
Message-ID: <575490.c6251417625@nixpkgs.nixlore.dev>
In-Reply-To: <575490@nixpkgs.nixlore.dev>
References: <575490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575490#issuecomment-6251417625
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Root cause in https://github.com/libarchive/libarchive/pull/3456 ; revert it (as seen by the reference at the end of this PR) and this will fix it, the blast radius is way bigger than Lix.
