From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dorion: build with pnpm 10
Date: Fri, 03 Jul 2026 10:02:16 +0000
Message-ID: <537778.r4624922304@nixpkgs.nixlore.dev>
In-Reply-To: <537778@nixpkgs.nixlore.dev>
References: <537778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537778#pullrequestreview-4624922304
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks good, I tested this by rebasing to master, binary opens a GUI. Both on here and on master I get an empty white window with no error logs, something is likely wrong with my set up.

Follow-up to fully fix the insecure warning due to `shelter`: https://github.com/NixOS/nixpkgs/pull/538074

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
