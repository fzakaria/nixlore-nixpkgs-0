From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.*: compile a few test suites with threaded runtime
Date: Tue, 30 Jun 2026 18:36:41 +0000
Message-ID: <537144.c4846817869@nixpkgs.nixlore.dev>
In-Reply-To: <537144@nixpkgs.nixlore.dev>
References: <537144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537144#issuecomment-4846817869
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These both have the same error message
```
GHC.Internal.Event.Thread.getSystemTimerManager: the TimerManager requires linking against the threaded runtime
```
Is there a way to search hydra logs for all other packages failing with the same error?
