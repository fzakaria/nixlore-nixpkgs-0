From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: pass through wrapper override arguments to unwrapped Gradle
Date: Sun, 02 Nov 2025 22:12:06 +0000
Message-ID: <457911.c3478416815@nixpkgs.nixlore.dev>
In-Reply-To: <457911@nixpkgs.nixlore.dev>
References: <457911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457911#issuecomment-3478416815
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do I build an unwrapped Gradle out of tree? My main problem was not being able to build from pre-release versions without resorting to overrideAttrs on an existing derivation. That was why I ended up exposing the `gen'` method in my fork.
