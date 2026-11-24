From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-cli-rs: init at 0.3.1
Date: Tue, 24 Nov 2026 16:32:46 +0000
Message-ID: <563557.c7137833518@nixpkgs.nixlore.dev>
In-Reply-To: <563557@nixpkgs.nixlore.dev>
References: <563557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563557#issuecomment-7137833518
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me just mark this as broken on Darwin. We could avoid the checkPhase errors by skipping tests, but I cannot continue to maintain the Darwin build and tests.

(Setting `__darwinAllowLocalNetworking = true;` fixes 3 of the 8 failing tests, but the other 5 still fail.)
