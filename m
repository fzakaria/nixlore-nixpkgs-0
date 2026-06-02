From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [25.11] libaec: 1.1.4 -> 1.1.7
Date: Tue, 02 Jun 2026 15:19:05 +0000
Message-ID: <527056.r4411125536@nixpkgs.nixlore.dev>
In-Reply-To: <527056@nixpkgs.nixlore.dev>
References: <527056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527056#pullrequestreview-4411125536
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff: https://github.com/Deutsches-Klimarechenzentrum/libaec/compare/v1.1.4...v1.1.7

Built on x86_64-linux and aarch64-linux and built a few dependents, things look fine. Diff and changelogs also look fine, this seems harmless. I didn't bother backporting originally since I assumed it'd require staging-25.11 and we weren't going to have another one of those, but I guess this was added as a dependency of something later. Thanks for checking and submitting this!

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
