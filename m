From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems.equals: only filter functions once
Date: Mon, 27 Apr 2026 03:13:00 +0000
Message-ID: <513844.c4323897529@nixpkgs.nixlore.dev>
In-Reply-To: <513844@nixpkgs.nixlore.dev>
References: <513844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513844#issuecomment-4323897529
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like the `test_equals_unequal` tests expect attrset merging to work

is attrset merging considered part of the public api? if not, i believe we can just make the tests modify `_withoutFunctions.*` instead
