From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] python314 failures
Date: Wed, 05 Aug 2026 20:40:29 +0000
Message-ID: <475732.c5197089987@nixpkgs.nixlore.dev>
In-Reply-To: <475732@nixpkgs.nixlore.dev>
References: <475732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475732#issuecomment-5197089987
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I went through the remaining unchecked packages today and removed those that either build successfully (tested on `x86_64-linux`), were marked as broken, were disabled for Python 3.14, or were removed. From the original list of 264 packages, we are now down to 114 packages. 🎉
> 
> I originally made this list for myself to track the remaining failing packages, but I thought it might be useful to post here, as there are quite a few packages that are still unchecked in the PR description but were taken care of in the meantime (e.g. in the last python-updates iteration). Maybe it makes sense to update the PR description with the current status of these packages. (I don't have the necessary permissions to do that.)
> 
> _Moved to the pr description - Thanks - Sigma :D_

Did another pass on this today because I noticed some unchecked packages that have been fixed in the meantime. Roughly five months later, and it looks like we're down to only 12 packages from the original list! 🎉 I'd call that a success!

- [x] aiokef #572807
- [x] aocd #572496
- [x] base64io #566228
- [x] class-doc https://github.com/OctoPrint/OctoPrint/commit/bbb581b68c6f59685e1d428b6276378670c57e49 https://github.com/NixOS/nixpkgs/pull/590004
- [x] dbt-common #571607
- [x] deepwave #572294
- [x] django-cacheops #565154
- [x] nuitka #567148
- [x] opentelemetry-instrumentation-urllib3
- [x] plum-py #572484
- [x] rtoml #552270
- [x] snowflake-connector-python #585762
