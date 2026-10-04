From: "ArtifyCZ" <ArtifyCZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbsd.make: fix broken build for linux
Date: Sun, 04 Oct 2026 22:41:58 +0000
Message-ID: <565687.c5985249090@nixpkgs.nixlore.dev>
In-Reply-To: <565687@nixpkgs.nixlore.dev>
References: <565687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565687#issuecomment-5985249090
X-GitHub-Login: ArtifyCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I might try to upstream it, but I think we should keep the patch for now. I also updated to the latest and the final NetBSD release 9.5 in the netbsd-9 stable branch, though we probably should do a follow up and upgrade to a newer stable branch (netbsd-10 or netbsd-11).
