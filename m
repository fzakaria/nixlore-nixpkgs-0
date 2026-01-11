From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] nixos/pam: add rule for `pam_umask`
Date: Sun, 11 Jan 2026 20:57:32 +0000
Message-ID: <479119.c3735806086@nixpkgs.nixlore.dev>
In-Reply-To: <479119@nixpkgs.nixlore.dev>
References: <479119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479119#issuecomment-3735806086
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we do everything right with the defaults, this option should ideally be useful to almost nobody. The reason for backporting it is that some people are following the issue and would like a solution quickly. The change that enables this rule by default includes a release note.
