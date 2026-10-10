From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cuda_compat: incorrectly marked as unavailable on cuda 13.1 and 13.2
Date: Sat, 10 Oct 2026 16:06:57 +0000
Message-ID: <508182.c6099488625@nixpkgs.nixlore.dev>
In-Reply-To: <508182@nixpkgs.nixlore.dev>
References: <508182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508182#issuecomment-6099488625
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should have been "resolved" by #567786 -- it's now disabled by default since we cannot know what the host driver version is and it's unclear to me whether there are repercussions for injecting an older cuda_compat prior to a newer host driver.
