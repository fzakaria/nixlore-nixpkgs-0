From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ocrmypdf: 16.11.1 -> 16.12.0
Date: Thu, 13 Nov 2025 01:18:39 +0000
Message-ID: <460811.c3524664830@nixpkgs.nixlore.dev>
In-Reply-To: <460811@nixpkgs.nixlore.dev>
References: <460811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460811#issuecomment-3524664830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We regularly clean out the list of relaxed deps to not collect to many entries. It should either get a comment to not be removed or just run the build once. If it succeeds it likely works as upstream likes to pin very eagerly.
