From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: install Darwin resources into Contents/Resources
Date: Mon, 12 Oct 2026 03:16:21 +0000
Message-ID: <566097.r5486246901@nixpkgs.nixlore.dev>
In-Reply-To: <566097@nixpkgs.nixlore.dev>
References: <566097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566097#pullrequestreview-5486246901
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems reasonable to me. Can't test since I don't have a mac. Curious as to the change from `MacOS` to `Resources`, but if that's what get things working I'm on board. Also, is there a reason `cp` here is preferred over `ln`?

Reviewed-by: xyven1 <xyven1@users.noreply.github.com>
