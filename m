From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3.pkgs.{numpy: 2.3.5 -> 2.4.1, scipy: 1.16.3 -> 1.17.0}
Date: Sun, 11 Jan 2026 08:44:42 +0000
Message-ID: <477443.c3734252894@nixpkgs.nixlore.dev>
In-Reply-To: <477443@nixpkgs.nixlore.dev>
References: <477443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477443#issuecomment-3734252894
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The first commit LGTM. The 2nd and last commit look strange to me - it seems like you want to make `cfg` in the 2nd commit configurable - and are inventing some strange interface where you need to change `passthru` via `.overrideAttrs` or something. If `cfg` should be configurable - shouldn't this just be promoted to a proper function argument to be changed with `.override`, having a default value of the current thing?

Well you interpreted my intentions mostly correctly. I wish to make these attributes slightly easier to configure (in comparison to the `let in` situation that was before), but I don't want to fully expose that API in an argument, because in principal the values of these attributes should work for 99% of people.
