From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bruno: nixpkgs version looks different compared to downloaded appimage
Date: Fri, 16 Jan 2026 18:21:04 +0000
Message-ID: <479819.c3761259997@nixpkgs.nixlore.dev>
In-Reply-To: <479819@nixpkgs.nixlore.dev>
References: <479819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479819#issuecomment-3761259997
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the clarification, I can reproduce it now.

I tried to run bruno from source using their [CONTRIBUTING.md](https://github.com/usebruno/bruno/blob/v3.0.2/contributing.md) docs which is basically `npm i` and `npm run dev` and I got the same result as what you observed in nixpkgs: javascript files are not shown.

The only modification I did is replace electron in `node_modules` with nixpkgs' `electron_37` package as it didn't work out of the box, I don't think this should influence the reproducibility of this bug.
I don't think this is a nixpkgs issue, we should reach out to upstream that there are differences between the AppImage and the source built applications.
