From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] podman: use `systemdMinimal`, {crun,conmon}: minor cleanup
Date: Thu, 04 Dec 2025 00:36:19 +0000
Message-ID: <462533.c3609408750@nixpkgs.nixlore.dev>
In-Reply-To: <462533@nixpkgs.nixlore.dev>
References: <462533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462533#issuecomment-3609408750
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The scope of the PR expanded, so title should be changed to reflect it.

---

Ack on `podman` change - its dependency is for journal log driver that needs base libraries included with Minimal: https://github.com/coreos/go-systemd/blob/ce60782c0aabb616faa8e60f91e639d91f631e99/sdjournal/functions.go#L36

To confirm the change, I'd run tests included with the touched packages.
