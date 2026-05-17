From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.11] pocket-id: fix CVE-2026-43983, 1.15.0 -> 1.16.0
Date: Sun, 17 May 2026 19:47:33 +0000
Message-ID: <519749.c4472305760@nixpkgs.nixlore.dev>
In-Reply-To: <519749@nixpkgs.nixlore.dev>
References: <519749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519749#issuecomment-4472305760
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Strange, the aarch64-darwin failure is due to a FOD hash mismatch in pnpm-deps: [gepbird/nixpkgs-review-gha/actions/runs/25962801520/job/76320976616#step:6:709](https://github.com/gepbird/nixpkgs-review-gha/actions/runs/25962801520/job/76320976616#step:6:709)

Interesting, I wonder if
- it happens on 25.11, master or only after this update,
- if it's really a problem with the `fetchPnpmDeps` or GHA darwin runners,
- what's the difference between of the store paths behind the 2 hashes

I'm quite busy for the next few days and don't have a better darwin machine than GHA runners, can you take a look at this @Scrumplex ?
