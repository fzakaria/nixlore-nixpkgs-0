From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pika: 1.3.2 -> 1.5.1
Date: Thu, 03 Dec 2026 22:07:45 +0000
Message-ID: <597203.c7393780178@nixpkgs.nixlore.dev>
In-Reply-To: <597203@nixpkgs.nixlore.dev>
References: <597203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597203#issuecomment-7393780178
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `1febdfaf37a053c028d22076dd2109c9ab4a9c1c`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- fittrackee

  ✅ 37 packages built:

- errands
- calendar-cli
- canaille
- etesync-dav
- open-web-calendar
- plann
- gtg
- clockenstein
- python313Packages.dramatiq
- python313Packages.dramatiq-abort
- python313Packages.fedora-messaging
- python313Packages.periodiq
- python313Packages.pika
- python313Packages.pika-pool
- python313Packages.radicale-infcloud
- python313Packages.dramatiq-eager-broker
- python313Packages.flask-dramatiq
- python314Packages.caldav
- python314Packages.dramatiq
- python314Packages.dramatiq-abort
- python314Packages.dramatiq-eager-broker
- python314Packages.fedora-messaging
- python314Packages.flask-dramatiq
- python314Packages.periodiq
- python314Packages.pika
- python314Packages.pika-pool
- python314Packages.radicale-infcloud
- python313Packages.weblate-schemas
- python314Packages.weblate-schemas
- radicale
- python313Packages.caldav
- tests.home-assistant-components.caldav
- authentik
- python314Packages.swh-scheduler
- swh
- python313Packages.swh-scheduler
- weblate

`fittrackee` did not fail on pika: all 3846 of its tests passed, and the build failed afterwards when `pg_ctl` timed out stopping the test PostgreSQL server (`pg_ctl: server does not shut down`) while the machine was busy with parallel builds. It reaches pika only through `dramatiq` and uses dramatiq's Redis broker. I did not rebuild it on its own.

The review ran on the bump commit; the later `add updateScript` commit does not change any build output.

Assisted by Claude Code (Claude Opus 5.5).
