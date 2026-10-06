From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] immich: 2.7.5 -> 3.0.1
Date: Tue, 06 Oct 2026 15:31:50 +0000
Message-ID: <539560.r5430840465@nixpkgs.nixlore.dev>
In-Reply-To: <539560@nixpkgs.nixlore.dev>
References: <539560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539560#pullrequestreview-5430840465
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm in agreement with @Scrumplex and @diogotcorreia here this should not be backported like this. As it is a breaking change. Feel free to create a new package for immich 3 which or a custom patch for just the CVE.
