From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python3.11-uncertainties`
Date: Mon, 27 Oct 2025 13:43:12 +0000
Message-ID: <456174.c3451360972@nixpkgs.nixlore.dev>
In-Reply-To: <456174@nixpkgs.nixlore.dev>
References: <456174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456174#issuecomment-3451360972
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be a flaky test: https://github.com/lmfit/uncertainties/issues/343. I think it's safe to disable it in Nixpkgs if it's causing build failures.
