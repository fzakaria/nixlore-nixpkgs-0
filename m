From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "Merge remote-tracking branch 'origin/master' into staging-next"
Date: Sat, 23 Aug 2025 14:49:06 +0000
Message-ID: <436200.c3217077363@nixpkgs.nixlore.dev>
In-Reply-To: <436200@nixpkgs.nixlore.dev>
References: <436200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436200#issuecomment-3217077363
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am now validating this PR by doing the `git revert 106b1418bc30cbae35addcb643a883e22de9573b` on top of the revert here. I should be getting conflicts where @mweinelt had resolved them. Some regular package files look all OK - the changes I get would be a downgrade, so that's fine.

For `python-packages` I am not sure, yet. I am getting a lot more changes than expected.
