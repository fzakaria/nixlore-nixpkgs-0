From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scanservjs: package the backend with the frontend
Date: Sun, 07 Jun 2026 16:51:51 +0000
Message-ID: <492318.c4643315498@nixpkgs.nixlore.dev>
In-Reply-To: <492318@nixpkgs.nixlore.dev>
References: <492318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492318#issuecomment-4643315498
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @rhoriguchi could you add a `package` field too? Or should that go in a different PR?
> 
> Done

Same PR is usually fine, but please keep things logically separate at least in the git commit level.

This PR is fixing a pretty severe issue with the newer packages not using any of the configuration from the NixOS module, right? That's pretty hard to pick up from the current git commit message ("scanservjs: package the backend with the frontend") and a patch that has a lot of unrelated formatting changes(?).

Can you please keep the git commits on topic, and explain the issue & fix in the commit message? If you feel like referencing a github issue, it should probably also be in the git commit message.

If the patches are on topic and well documented, you'll likely get the patch merged faster. At least it works that way with me.
