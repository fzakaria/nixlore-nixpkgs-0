From: "oliver-ni" <oliver-ni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devin-desktop: mark as broken due to downloads being unavailable
Date: Tue, 24 Nov 2026 22:09:33 +0000
Message-ID: <592672.c7145879280@nixpkgs.nixlore.dev>
In-Reply-To: <592672@nixpkgs.nixlore.dev>
References: <592672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592672#issuecomment-7145879280
X-GitHub-Login: oliver-ni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the bulk deletions here were a one-time occurrence, we yanked these older versions because they contained some internal strings that were supposed to get excluded from the build - i'm very sorry about the disruption we caused here. i don't believe nixpkgs is an officially supported distribution for devin desktop, but i understand that this is disruptive to pkg maintainers and will try to avoid this going forward

we usually retain versions indefinitely so download links should always work (besides this incident)

i put up a PR #592717 to update the version to a working one
