From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darktable: 5.6.0 -> 5.6.2
Date: Mon, 05 Oct 2026 22:37:51 +0000
Message-ID: <570649.c6004604861@nixpkgs.nixlore.dev>
In-Reply-To: <570649@nixpkgs.nixlore.dev>
References: <570649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570649#issuecomment-6004604861
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the Darwin issue (see https://github.com/NixOS/nixpkgs/pull/558358#issuecomment-6002959719), my plan is to first check whether 5.6.2 happens to fix the hang by itself. If that's no the case, I have another commit already prepared that sets versionCheckProgram on Darwin as  suggested.
