From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: can't run actions that contain hashFiles() function
Date: Sat, 26 Sep 2026 17:57:47 +0000
Message-ID: <566909.c5848526442@nixpkgs.nixlore.dev>
In-Reply-To: <566909@nixpkgs.nixlore.dev>
References: <566909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566909#issuecomment-5848526442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#541445 is not on 26.05 and was not backported, so the workaround described in the issue should there still work.

#524856 disabled nodejs 20 already in May.

> It looks like the (likely LLM generated) change removed symlink without author questioning why it was there and if it is still needed.

I think the alternative would have been to mark the package broken if it really does not work at all without nodejs 20.

---

This likely requires a fix upstream. Nodejs 20 is not coming back at this point.
