From: "ndenissov" <ndenissov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncalayer: init at 1.4
Date: Thu, 27 Aug 2026 14:17:30 +0000
Message-ID: <540015.c5440458892@nixpkgs.nixlore.dev>
In-Reply-To: <540015@nixpkgs.nixlore.dev>
References: <540015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540015#issuecomment-5440458892
X-GitHub-Login: ndenissov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thanks for the review! I've addressed all the feedback:
- Removed `gtk2` from dependencies
- Moved `runScript` into a dedicated shell script (`ncalayer-run.sh`)
- Cleaned up the `meta` block (removed `with lib;` and qualified `lib.licenses` / `lib.maintainers`)
