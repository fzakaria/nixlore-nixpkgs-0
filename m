From: "Mahdi-zarei" <Mahdi-zarei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] throne: 1.2.4 -> 1.3.1
Date: Fri, 25 Sep 2026 06:29:18 +0000
Message-ID: <566708.c5827948420@nixpkgs.nixlore.dev>
In-Reply-To: <566708@nixpkgs.nixlore.dev>
References: <566708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566708#issuecomment-5827948420
X-GitHub-Login: Mahdi-zarei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The security issues that come with the verifications disabled are mostly valid only when the Core runs as root via SUID, and is contained to operating the core by other applications. Given my understanding that SUID is no longer being set and only capabilities are being given, the security risks are practically the same as having network changes made to one's system from arbitrary executors on the system that can run the Core.
