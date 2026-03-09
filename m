From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.beets: 2.6.2 -> 2.7.1
Date: Mon, 09 Mar 2026 01:14:03 +0000
Message-ID: <497752.c4020493864@nixpkgs.nixlore.dev>
In-Reply-To: <497752@nixpkgs.nixlore.dev>
References: <497752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497752#issuecomment-4020493864
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

beets-alternatives, beets-audible, and beets-minimal failures appear to be spurious.

Beetcamp errors are caused by its `rich-tables` dependency only supporting `multimethod<2`, where nixpkgs only has `python3Packages.multimethod` version 2.0.2, and this apparently breaks it. Unsure what to do here, but I really don't want to patch rich-tables lol

Full beetcamp build log is at https://gist.github.com/pyrox0/9e18c760c3ada11bebdb97f9da469529
