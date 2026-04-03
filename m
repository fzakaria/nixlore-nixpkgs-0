From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dropbox: drop support for i686; 217.4.4417 -> 246.4.3513
Date: Fri, 03 Apr 2026 20:36:26 +0000
Message-ID: <502849.c4185106028@nixpkgs.nixlore.dev>
In-Reply-To: <502849@nixpkgs.nixlore.dev>
References: <502849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502849#issuecomment-4185106028
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why so? 

I saw there's some related Dropbox packages (`dropbox-cli` and `caja-dropbox`) and I wasn't sure whether this would impact them / necessitate further changes, but now that I had time to investigate they seem to be unimpacted.

> And if so, do you want to open one?

I've gone ahead and updated this one.

* Does this warrant a release notes entry? Technically it's a breaking change, but I don't think many people were actually using the `i686` package (or there would be issues/discussion that it's stopped working by now).
* Is this backport-able to the stable branch? (Same reasoning as above)

> You can always override locally if its urgent for you

I was actually doing this to help someone who is new to NixOS, and overriding locally is not very accessible to them. (They're now using a local override indeed, but I'd still like to get this merged)
