From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kddockwidgets: 2.5.0 -> 2.5.1
Date: Sat, 31 Oct 2026 14:40:28 +0000
Message-ID: <581382.r5723337644@nixpkgs.nixlore.dev>
In-Reply-To: <581382@nixpkgs.nixlore.dev>
References: <581382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581382#pullrequestreview-5723337644
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The version bump only contains a soversion bump (because upstream forgot it when they changed the ABI in 2.5.0), so the impact should be pretty minimal.
Tested executables of hotspot, kdenlive and pcsx2, they all work correctly.

Reviewed-by: hesiod <hesiod@users.noreply.github.com>
