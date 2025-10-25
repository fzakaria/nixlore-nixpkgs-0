From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: remove broken run-program test
Date: Sat, 25 Oct 2025 15:49:07 +0000
Message-ID: <455569.c3446853324@nixpkgs.nixlore.dev>
In-Reply-To: <455569@nixpkgs.nixlore.dev>
References: <455569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455569#issuecomment-3446853324
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it's unfair to characterize this as a Hydra issue--I can repro on my local machine. The base of #453099 (which was nixpkgs-unstable at the time) doesn't show the issue, but by the time it got merged into staging, the issue appears. The bump from 2.5.7 to 2.5.9 is almost certainly a red herring.
