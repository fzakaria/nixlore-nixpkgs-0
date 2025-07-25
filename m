From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildGoModule: add buildTestBinaries option, add tests
Date: Fri, 25 Jul 2025 12:30:58 +0000
Message-ID: <427334.r3054531061@nixpkgs.nixlore.dev>
In-Reply-To: <427334@nixpkgs.nixlore.dev>
References: <427334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427334#pullrequestreview-3054531061
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

From what I have been able to test out, this seems to work great. The only thing that was a little surprising to me was to see `result` be the test results. Just from the option name `buildTestBinaries` I would have assumed to find the compiled bin in `result/`.

(If this is a general nixpkgs convention that I am not aware of, disregard the above, of course.)

Reviewed-by: charludo <charludo@users.noreply.github.com>
