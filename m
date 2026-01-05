From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: homebridge-config-ui-x
Date: Mon, 05 Jan 2026 15:43:10 +0000
Message-ID: <476761.c3710957046@nixpkgs.nixlore.dev>
In-Reply-To: <476761@nixpkgs.nixlore.dev>
References: <476761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476761#issuecomment-3710957046
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kfiz Thanks for catching this!  I did some testing, and I was able to reproduce the failure on version `5.8.0` by forcing the node version to `nodejs_24`, and was then able to see that the build succeeds on the latest version (`5.14.0`) on `nodejs_24`, so I have put up a PR here to upgrade the version: https://github.com/NixOS/nixpkgs/pull/477189
