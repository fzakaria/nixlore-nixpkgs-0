From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists: add uniqueByString
Date: Fri, 19 Dec 2025 14:41:30 +0000
Message-ID: <459228.c3675323204@nixpkgs.nixlore.dev>
In-Reply-To: <459228@nixpkgs.nixlore.dev>
References: <459228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459228#issuecomment-3675323204
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation for https://github.com/NixOS/nixpkgs/pull/452088
Linked lists would allow to cut down time complexity from O(n^2) to O(n log n).
Without linked lists this has the same behavior and time complexity as `unique`.
