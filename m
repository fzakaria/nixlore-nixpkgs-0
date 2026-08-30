From: "3j14" <3j14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitfourchette: init at 1.11.0
Date: Sun, 30 Aug 2026 14:49:55 +0000
Message-ID: <533880.c5469379470@nixpkgs.nixlore.dev>
In-Reply-To: <533880@nixpkgs.nixlore.dev>
References: <533880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533880#issuecomment-5469379470
X-GitHub-Login: 3j14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 thank you for your review! I learned a lot of new stuff while implementing `pytestCheckHook` and I think it looks a lot cleaner now.

I also managed to fix the last failing test by using `writableTmpDirAsHomeHook` in `nativeCheckInputs` such that the `$HOME/.ssh` directory can be created by the `ssh-agent`.

As for the usage of `with python3Packages`, I'm happy to change it to whatever you prefer, i.e. global or per requirement list (refer to my comment following you review).
