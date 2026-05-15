From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] chromium,electron: fix build with rust 1.95
Date: Fri, 15 May 2026 12:36:02 +0000
Message-ID: <520266.c4459801082@nixpkgs.nixlore.dev>
In-Reply-To: <520266@nixpkgs.nixlore.dev>
References: <520266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520266#issuecomment-4459801082
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I appreciate the effort, but this is overly verbose and does not fix `electron_39` nor `electron_40`.

Right... Thanks for letting me know!

> We don't need to support both `since(2026-01-27)` and `since(1.95)`. Picking just one, like you mentioned in your pull request description, will do. We have no nightly Rust in nixpkgs and nixpkgs is the only consumer of this patch.

To be honest, I tried making a patch that could be upstreamed, since this problem is not nixpkgs-specific. But yes, I see your point of having a simpler patch here.

> In which case I would also appreciate if the commit title could be updated to mention both `chromium` and `electron` (e.g. `chromium,electron: ...`).

Yes, that sounds good to me, I'll apply the changes you suggested!
