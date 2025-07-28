From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Mon, 28 Jul 2025 03:02:55 +0000
Message-ID: <428972.c3125165057@nixpkgs.nixlore.dev>
In-Reply-To: <428972@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#issuecomment-3125165057
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven’t tested all the DMs here personally but I know they were checked over.

I tested them manually and also wrote this test for them: https://gist.github.com/ElvishJerricco/7a435a0061ccd2db6002f64a03d38d93

The reason that test isn't in this PR is because `sleep 10` is not an acceptable way to wait for the DM to show up. If anyone has a better idea we can try to get that in here.
