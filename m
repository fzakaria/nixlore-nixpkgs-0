From: "wjkoh" <wjkoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macfuse-stubs: 4.8.0 -> 5.1.3
Date: Sun, 01 Feb 2026 16:42:41 +0000
Message-ID: <458276.c3831367806@nixpkgs.nixlore.dev>
In-Reply-To: <458276@nixpkgs.nixlore.dev>
References: <458276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458276#issuecomment-3831367806
X-GitHub-Login: wjkoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for updating macFUSE! This PR fixes #484247. Additionally, sshfs for Darwin is currently pinned at 2.10.0, even though the latest version is 3.7.5. This was likely due to the limitations of the older macFUSE; this PR should unblock that pinning. Check out #484251 if you're interested.
