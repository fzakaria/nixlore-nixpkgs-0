From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] python314 failures
Date: Fri, 06 Mar 2026 19:41:38 +0000
Message-ID: <475732.c4013752727@nixpkgs.nixlore.dev>
In-Reply-To: <475732@nixpkgs.nixlore.dev>
References: <475732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475732#issuecomment-4013752727
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went through the remaining unchecked packages today and removed those that either build successfully (tested on `x86_64-linux`), were marked as broken, were disabled for Python 3.14, or were removed. From the original list of 264 packages, we are now down to 114 packages. 🎉

I originally made this list for myself to track the remaining failing packages, but I thought it might be useful to post here, as there are quite a few packages that are still unchecked in the PR description but were taken care of in the meantime (e.g. in the last python-updates iteration). Maybe it makes sense to update the PR description with the current status of these packages. (I don't have the necessary permissions to do that.)

*Moved to the pr description - Thanks - Sigma :D*
