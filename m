From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clippy-copy: init at 1.6.9
Date: Thu, 14 May 2026 13:26:02 +0000
Message-ID: <518816.c4451052540@nixpkgs.nixlore.dev>
In-Reply-To: <518816@nixpkgs.nixlore.dev>
References: <518816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518816#issuecomment-4451052540
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the skipped tests, I think it's possible to use `checkFlags` to skip all clipboard related tests (however, basically all tests hit the clipboard or spotlight so maybe keeping it disabled as is is better?)

Yes, I already give it a look, but as you mention, it is mostly all tests, so it is a good reason to keep them disabled.
