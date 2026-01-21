From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indilib: 2.1.6 -> 2.1.9; indi-3rdparty: 2.1.6.2 -> 2.1.9
Date: Wed, 21 Jan 2026 23:38:20 +0000
Message-ID: <472825.c3781641086@nixpkgs.nixlore.dev>
In-Reply-To: <472825@nixpkgs.nixlore.dev>
References: <472825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472825#issuecomment-3781641086
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed darwin from the platforms for the affected packages and marked them broken for darwin with a comment. Since they break now with autopatchelf I think this is not really solvable without access to a darwin system.
