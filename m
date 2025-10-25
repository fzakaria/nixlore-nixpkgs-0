From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: 1.8.1 -> 1.9.1
Date: Sat, 25 Oct 2025 10:38:25 +0000
Message-ID: <451818.c3446547140@nixpkgs.nixlore.dev>
In-Reply-To: <451818@nixpkgs.nixlore.dev>
References: <451818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451818#issuecomment-3446547140
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There was a line in the patch that prevented it from applying. Fixed and added the updated patch here.

Probably, I did a similar thing. I swapped the last parts in the patch and it worked. The last part was creating the `xfixes.h` file, while the previous part was adding changes to it. Weird. Maybe some `patch` flag can ignore the order of these parts...
