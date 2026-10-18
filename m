From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gopher64: 1.1.20 -> 1.1.42, fix build on darwin
Date: Sun, 18 Oct 2026 14:16:44 +0000
Message-ID: <548230.c6250963601@nixpkgs.nixlore.dev>
In-Reply-To: <548230@nixpkgs.nixlore.dev>
References: <548230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548230#issuecomment-6250963601
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin is currently broken on master too. Seems like a cargo-bundle breaking change was the culprit.
