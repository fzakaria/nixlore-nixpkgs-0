From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral_213: init at 2.13.0
Date: Sat, 21 Nov 2026 20:51:04 +0000
Message-ID: <591428.c7069051826@nixpkgs.nixlore.dev>
In-Reply-To: <591428@nixpkgs.nixlore.dev>
References: <591428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591428#issuecomment-7069051826
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point. I will unconditionally switch to =always since older version should also work fine with it. And I will avoid adding a separate restore test case since this package is only necessary for migration. Master doesn't have this as a test case too, so if we were to add this coverage, it should start there.
