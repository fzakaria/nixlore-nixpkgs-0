From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-matter-server: bundle dashboard
Date: Sat, 04 Oct 2025 12:20:57 +0000
Message-ID: <446981.c3368177966@nixpkgs.nixlore.dev>
In-Reply-To: <446981@nixpkgs.nixlore.dev>
References: <446981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446981#issuecomment-3368177966
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the dashboard expression should be in its own file, which could also keep the diff cleaner.

After making the other suggested changes, I didn't move the dashboard to its own file for two reasons:

1. The diff is now much clearer when using the package option with override.
2. The dashboard is not useful without the python server

Please let me know if this reasoning was incorrect.
