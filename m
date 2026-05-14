From: "m4r1vs" <m4r1vs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clippy-copy: init at 1.6.9
Date: Thu, 14 May 2026 13:16:49 +0000
Message-ID: <518816.c4450986641@nixpkgs.nixlore.dev>
In-Reply-To: <518816@nixpkgs.nixlore.dev>
References: <518816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518816#issuecomment-4450986641
X-GitHub-Login: m4r1vs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the skipped tests, I think it's possible to use `checkFlags` to skip all clipboard related tests (however, basically all tests hit the clipboard or spotlight so maybe keeping it disabled as is is better?)
