From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mercurial: 7.2.2 -> 7.2.6, fix passthru tests
Date: Fri, 04 Dec 2026 13:06:51 +0000
Message-ID: <597308.c7412388784@nixpkgs.nixlore.dev>
In-Reply-To: <597308@nixpkgs.nixlore.dev>
References: <597308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597308#issuecomment-7412388784
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This current staging-next cycle is currently intended to be a small one to ship _other_ security fixes ASAP, so as uncomfortable as it is we probably do want to land this in staging and prioritize making the next staging loop as quick as we can.

We should separately try to minimize the number of rebuilds we get from updating Mercurial, most of which are as a result of it being a nativeCheckInput of pdm-backend...
