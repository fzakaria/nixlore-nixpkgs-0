From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Thu, 09 Oct 2025 23:54:33 +0000
Message-ID: <445447.c3387812991@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3387812991
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is no way of knowing what breaks ahead of time, except doing a dedicated hydra jobset. For which we did not have the people capable of performing that very specific (and time-intensive) task. If all people with the required skillset are busy doing other things, then there is simply no other way. Telling tales about what we should have done is easy, but it just does not work that way. People doing work for free is not guaranteed.

This is appreciated, thanks. It sounds like CI tech and human resources are the main bottlenecks here. Ideally this could mostly be a diff of working packages between staging-next and master before merge, but without the ability to build all packages (or, more narrowly, all packages affected by this change) there isn't much that can be done automatically.

Most of us are indeed talking about the ideal future, but please don't take this as an indictment against yourself or the people doing the hard work. I think we all are uncomfortable about the fact that testing the buildability of nixpkgs is so expensive and time-consuming that it is functionally impossible.
