From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: multiple fixes
Date: Fri, 02 Oct 2026 12:11:59 +0000
Message-ID: <569264.c5952033669@nixpkgs.nixlore.dev>
In-Reply-To: <569264@nixpkgs.nixlore.dev>
References: <569264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569264#issuecomment-5952033669
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welp, guess I'll add the Python version bump to this then.
My clusters have been running Ceph on Python 3.14 for a while, and while I was waiting for the build to succeed before bumping, I guess these changes are only going to *nixos-unstable* so it should be fine?

> I couldn't display the error on your Hydra

Oh, interesting.
I didn't know the logs were fetched directly from the S3 bucket (and only the full logs, the truncated ones are proxied by Hydra).
That one is IPv6-only, so that's probably why.
My Hydra *would* be IPv6-only, if it weren't for GitHub :/

---

Anyway, link to the build has been updated, and it's [attempting to build Ceph right away](https://hydra.cloud.bsocat.net/build/1270079/nixlog/3/tail).
