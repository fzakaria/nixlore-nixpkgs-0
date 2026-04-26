From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envypn-font: use installFonts
Date: Sun, 26 Apr 2026 02:13:16 +0000
Message-ID: <513541.c4321060225@nixpkgs.nixlore.dev>
In-Reply-To: <513541@nixpkgs.nixlore.dev>
References: <513541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513541#issuecomment-4321060225
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`postInstall` takes place before `installFont`, causing the `fonts.dir` to not be properly generated!
