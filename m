From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: weblate
Date: Tue, 22 Sep 2026 17:14:34 +0000
Message-ID: <565921.c5780792131@nixpkgs.nixlore.dev>
In-Reply-To: <565921@nixpkgs.nixlore.dev>
References: <565921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565921#issuecomment-5780792131
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to come from line 50 of settings_test, for the purpose of parallel execution. This is made a "TemporaryDirectory" (from tempfile). Anyway, that is enought to convince this is not a real issue, and that it can be safely disabled.

Going to make a PR soon.
