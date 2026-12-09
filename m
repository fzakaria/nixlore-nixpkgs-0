From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] fceux: backport CVE-2026-136918
Date: Wed, 09 Dec 2026 07:47:40 +0000
Message-ID: <599075.r6256095947@nixpkgs.nixlore.dev>
In-Reply-To: <599075@nixpkgs.nixlore.dev>
References: <599075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599075#pullrequestreview-6256095947
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There is no good reason to vendor this, 
use fetch patch on https://github.com/TASEmulators/fceux/commit/d9132c2a37bf05e31b8a09f9ad938d46ff193bf1
