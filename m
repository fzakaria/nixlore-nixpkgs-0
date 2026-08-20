From: "anadon" <anadon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkosi: "mkosi vm" fails because mkosi-sandbox wrapper breaks sandbox.main() __name__ guard
Date: Thu, 20 Aug 2026 22:48:41 +0000
Message-ID: <510068.c5362996370@nixpkgs.nixlore.dev>
In-Reply-To: <510068@nixpkgs.nixlore.dev>
References: <510068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510068#issuecomment-5362996370
X-GitHub-Login: anadon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also running into this issue. Do you have any idea on how this could be fixed?

IIRC, it depends on upstream not hard coding certain paths.  They've not done much because for them it is treated like an internal tool and they don't run tests on something like NixOS themselves.  You'd likely have to submit a patch series to fix all this.
