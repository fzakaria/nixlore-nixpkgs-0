From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] honk: drop
Date: Mon, 18 May 2026 04:48:49 +0000
Message-ID: <510538.rc3256406103@nixpkgs.nixlore.dev>
In-Reply-To: <510538.rc3141679005@nixpkgs.nixlore.dev>
References: <510538@nixpkgs.nixlore.dev> <510538.rc3141679005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510538#discussion_r3256406103
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json

The purpose here is for anyone trying to access the old Honk docs to be redirected to some place that tells them it's gone now, without them having to look for this PR.

That some place would be the 2605 (before 24th) or 2611 release notes in this case. Then, `redirects.json` can have the mapping from the old anchors to the new one.

Tangential to the topic, I don't think we should modify old release notes.
