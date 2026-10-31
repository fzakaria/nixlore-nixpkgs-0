From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: use system aws-lc
Date: Sat, 31 Oct 2026 13:27:37 +0000
Message-ID: <580571.c6543972299@nixpkgs.nixlore.dev>
In-Reply-To: <580571@nixpkgs.nixlore.dev>
References: <580571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580571#issuecomment-6543972299
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> most passthru tests pass, but there are new unit tests in the checkPhase to ignore that attempt to access the web. Doesn't effect the build output.

I finally built deno on master with unit tests and didn't encounter any failures. Somehow, the tests are prone to fail on Hydra, but almost never on less congested systems. So either you have seen a flaky test or something else, but that is weird considering you've seen network access failures.
