From: "krishnans2006" <krishnans2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chipwhisperer: 5.7.0 -> 6.0.0
Date: Tue, 10 Mar 2026 05:32:32 +0000
Message-ID: <490216.c4028808999@nixpkgs.nixlore.dev>
In-Reply-To: <490216@nixpkgs.nixlore.dev>
References: <490216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490216#issuecomment-4028808999
X-GitHub-Login: krishnans2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually the version should be `6.0.0b` instead of `6.0.0`, right? Otherwise the update script will break again next time.

@UlyssesZh I think the `6.0.0b` is a one-time thing (to avoid duplicate tags), and future versions should be `6.0.1`, etc.

I'm not too aware of how the update script works - do I still need to match the git tag exactly? For context, the PyPI release is listed as `6.0.0` - it's just the tag on GitHub.
