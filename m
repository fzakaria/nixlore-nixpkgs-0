From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: remove `disabled = pythonOlder` where it's matching only removed Python
Date: Wed, 13 Aug 2025 10:27:22 +0000
Message-ID: <426616.c3183195660@nixpkgs.nixlore.dev>
In-Reply-To: <426616@nixpkgs.nixlore.dev>
References: <426616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426616#issuecomment-3183195660
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> creating a script for the complete workflow would be the way to go

what if there's multiple versions mentioned, translated from, say, `">=3.8,<3.12"` (which is `disabled = pythonOlder "3.8" || pythonAtLeast "3.12"`)?
