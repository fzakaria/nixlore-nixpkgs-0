From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: fix systemdLibs dependency
Date: Thu, 14 Aug 2025 13:12:56 +0000
Message-ID: <433641.r3120546233@nixpkgs.nixlore.dev>
In-Reply-To: <433641@nixpkgs.nixlore.dev>
References: <433641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433641#pullrequestreview-3120546233
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@drupol - `php` doesn't use too much from `systemd`, just the `sd-daemon` stuff so we can just pull in the lighter `systemdLibs` instead of the full `systemd` closure

---

fun fact: there are even independent implementations of the basic `sd-daemon` stuff which can be substituted in place of `systemd` entirely

Reviewed-by: aanderse <aanderse@users.noreply.github.com>
