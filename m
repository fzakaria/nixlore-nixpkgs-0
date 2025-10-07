From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] poco: apply patch for CVE-2025-6375
Date: Tue, 07 Oct 2025 14:14:52 +0000
Message-ID: <448540.r3310341528@nixpkgs.nixlore.dev>
In-Reply-To: <448540@nixpkgs.nixlore.dev>
References: <448540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448540#pullrequestreview-3310341528
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM.

Nitpick: I do wonder if we even need the `expat` patch because we pull in our own at line 11.

Reviewed-by: tomodachi94 <tomodachi94@users.noreply.github.com>
